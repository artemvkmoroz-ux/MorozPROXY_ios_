import VLESSKitTunnel

final class PacketTunnelProvider: XrayPacketTunnelProvider {
    override var configOptions: XrayConfig.Options {
        .init(blockIPv6: false, logLevel: "info")
    }
}
