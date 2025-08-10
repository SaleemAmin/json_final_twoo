class Constants{
  static final String MONTH_URL = 'http://api.aladhan.com/v1/calendarByCity/2025/8?city=Lahore&country=Pakistan&method=2';
  static final String ALBUM_ULR = 'https://jsonplaceholder.typicode.com/photos';

  static String getUrlByCity(String city){
    String tempUrl = 'http://api.aladhan.com/v1/calendarByCity/2025/8?city=$city&country=Pakistan&method=2';
    return tempUrl;
  }

  static String getUrlByMonth(String month){
    String tempUrl = 'http://api.aladhan.com/v1/calendarByCity/2025/$month?city=Lahore&country=Pakistan&method=2';
    return tempUrl;
  }

  static String getUrlByyear(String year){
    String tempUrl = 'http://api.aladhan.com/v1/calendarByCity/$year/8?city=Lahore&country=Pakistan&method=2';
    return tempUrl;
  }
}