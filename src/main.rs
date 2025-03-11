use tokio::net::UdpSocket;
use std::io;

#[tokio::main]
async fn main() -> io::Result<()> {
    let socket = match UdpSocket::bind("127.0.0.1:8001").await {
        Ok(socket) => {
            println!("Bind operation succeeded! The app is active on port 8001");
            socket
        },
        Err(e) => {
            println!("Unable to bind! Another application is currently using port 8001: {}", e);
            return Err(e); // return the error to match the Result type
        }
    };

    let mut buf = [0; 65507];
    loop {
        let (len, addr) = socket.recv_from(&mut buf).await?;
        println!("{:?} bytes received from {:?}", len, addr);
        println!("received {} bytes {:#?}", len, &buf[..len]);
    }
}
