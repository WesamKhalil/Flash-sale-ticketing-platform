using System.Net;
using Microsoft.AspNetCore.Mvc.Testing;
using Xunit;

namespace FlashSaleTicketingPlatform.Tests;

public class HealthEndpointTests : WebApplicationFactory<Program>
{
    [Fact]
    public async Task Health_Endpoint_Should_Return_Success()
    {
        var client = CreateClient();
        var response = await client.GetAsync("/health");
        
        Assert.Equal(HttpStatusCode.OK, response.StatusCode);
        
        Assert.Equal(HttpStatusCode.Conflict, response.StatusCode);
    }
}