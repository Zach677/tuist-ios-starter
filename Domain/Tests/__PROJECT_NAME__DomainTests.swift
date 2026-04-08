import Testing
@testable import __PROJECT_NAME__Domain

@Test
func domainMarkerUsesProjectName() {
    #expect(__PROJECT_NAME__DomainMarker.title == "__PROJECT_NAME__")
}
