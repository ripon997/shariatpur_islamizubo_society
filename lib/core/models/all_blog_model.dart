import 'package:flutter/cupertino.dart';

class AllBlogResponseModel {
  final bool isAllBlogDataLoaded;
  final dynamic AllData;

  AllBlogResponseModel({
    required this.isAllBlogDataLoaded,
    required this.AllData,
  });
}

class AllData {
  final List<LetMakeChangeDataModel> letMakeChangeData;
  final List<OnGoingDataModel> onGoingData;
  final List<NewsDataModel> newsData;
  final List<ActivitiesDataModel> activitiesData;
  final List<VideoDataModel> videoData;
  final List<GalleryDataModel> galleryData;
  final List<LogoDataModel> logoData;
  final List<BloodBannerModel> bloodBanner;
  final List<DoYouKnowModel> doyouknow;
  final List<WhyDonateBloodModel> whyDonateBlood;
  final List<WhoCanDonateModel> WhoCanDonate;
  final List<BloodHeadingModel> bloodHeading;
  final List<BannerDataModel> bannerData;
  final List<TitlesAllModel> titlesAll;
  final List<VolunteerRulesAllModel> volunteerRulesAll;
  final List<HomeVideoUrlAllModel> homeVideoUrlAll;
  final List<DonateProjectDataModel> donateProjectData;
  final List<MemberRulesTitleModel> memberRulesTitle;
  final List<MemberRulesAllModel> memberRulesAll;
  final List<AddressAllModel> addressAll;
  final List<AboutUsALlModel> aboutUsAll;
  final List<LifeTimeDonorDataModel> lifeTimeDonorData;

  AllData({
    required this.letMakeChangeData,
    required this.onGoingData,
    required this.newsData,
    required this.activitiesData,
    required this.videoData,
    required this.galleryData,
    required this.logoData,
    required this.bloodBanner,
    required this.doyouknow,
    required this.whyDonateBlood,
    required this.WhoCanDonate,
    required this.bloodHeading,
    required this.bannerData,
    required this.titlesAll,
    required this.volunteerRulesAll,
    required this.homeVideoUrlAll,
    required this.donateProjectData,
    required this.memberRulesTitle,
    required this.memberRulesAll,
    required this.addressAll,
    required this.aboutUsAll,
    required this.lifeTimeDonorData,
  });
}

class LetMakeChangeDataModel {
  final String image;
  final String secondarytitle;
  final String description;
  final String url;
  final String hadis;
  final int id;
  final DateTime created_at;
  final DateTime updated_at;

  LetMakeChangeDataModel({
    required this.image,
    required this.secondarytitle,
    required this.description,
    required this.url,
    required this.hadis,
    required this.id,
    required this.created_at,
    required this.updated_at,
  });
}

class OnGoingDataModel {
  final String image;
  final String secendtitle;
  final String description;
  final int is_home;
  final int id;
  final DateTime created_at;
  final DateTime updated_at;

  OnGoingDataModel({
    required this.image,
    required this.secendtitle,
    required this.description,
    required this.is_home,
    required this.id,
    required this.created_at,
    required this.updated_at,
  });
}

class NewsDataModel {
  final int id;
  final String title;
  final String image;
  final DateTime date;
  final String description;
  final DateTime createdAt;
  final DateTime updatedAt;

  NewsDataModel({
    required this.id,
    required this.title,
    required this.image,
    required this.date,
    required this.description,
    required this.createdAt,
    required this.updatedAt,
  });
}

class ActivitiesDataModel {
  final int id;
  final String title;
  final String description;
  final DateTime createdAt;
  final DateTime updatedAt;

  ActivitiesDataModel({
    required this.id,
    required this.title,
    required this.description,
    required this.createdAt,
    required this.updatedAt,
  });
}

class VideoDataModel {
  final int id;
  final String title;
  final String url;
  final DateTime createdAt;
  final DateTime updatedAt;

  VideoDataModel({
    required this.id,
    required this.title,
    required this.url,
    required this.createdAt,
    required this.updatedAt,
  });
}

class GalleryDataModel {
  final int id;
  final String tohobil;
  final String image;
  final int showHome;
  final DateTime createdAt;
  final DateTime updatedAt;

  GalleryDataModel({
    required this.id,
    required this.tohobil,
    required this.image,
    required this.showHome,
    required this.createdAt,
    required this.updatedAt,
  });
}

class LogoDataModel {
  final int id;
  final String logo;
  final String logoText;
  final String aboutSite;
  final DateTime createdAt;
  final DateTime updatedAt;

  LogoDataModel({
    required this.id,
    required this.logo,
    required this.logoText,
    required this.aboutSite,
    required this.createdAt,
    required this.updatedAt,
  });
}

class BloodBannerModel {
  final int id;
  final String title;
  final String image;
  final DateTime created_at;
  final DateTime updated_at;

  BloodBannerModel({
    required this.id,
    required this.title,
    required this.image,
    required this.created_at,
    required this.updated_at,
  });
}

class DoYouKnowModel {
  final int id;
  final String description;
  final DateTime created_at;
  final DateTime updated_at;

  DoYouKnowModel({
    required this.id,
    required this.description,
    required this.created_at,
    required this.updated_at,
  });
}

class WhyDonateBloodModel {
  final int id;
  final String serial;
  final String description;
  final DateTime created_at;
  final DateTime updated_at;

  WhyDonateBloodModel({
    required this.id,
    required this.serial,
    required this.description,
    required this.created_at,
    required this.updated_at,
  });
}

class WhoCanDonateModel {
  final int id;
  final String serial;
  final String description;
  final DateTime created_at;
  final DateTime updated_at;

  WhoCanDonateModel({
    required this.id,
    required this.serial,
    required this.description,
    required this.created_at,
    required this.updated_at,
  });
}

class BloodHeadingModel{
  final int id;
  final String title1;
  final String title2;
  final String title3;
  final DateTime created_at;
  final DateTime updated_at;

  BloodHeadingModel({
    required this.id,
    required this.title1,
    required this.title2,
    required this.title3,
    required this.created_at,
    required this.updated_at
});
}

class BannerDataModel{
  final int id;
  final String title;
  final String image;
  final DateTime created_at;
  final DateTime updated_at;

  BannerDataModel({
    required this.id,
    required this.title,
    required this.image,
    required this.created_at,
    required this.updated_at,
});
}

class TitlesAllModel{
  final int id;
  final List<dynamic>titles;
  final DateTime created_at;
  final DateTime updated_at;
  final List<dynamic>details;

  TitlesAllModel({
    required this.id,
    required this.titles,
    required this.created_at,
    required this.updated_at,
    required this.details
});
}

class VolunteerRulesAllModel{
  final int id ;
  final String title;
  final List<dynamic> rules;
  final DateTime created_at;
  final DateTime updated_at;

  VolunteerRulesAllModel({
    required this.id,
    required this.title,
    required this.rules,
    required this.created_at,
    required this.updated_at
});
}

class HomeVideoUrlAllModel{
  final int id ;
  final String title;
  final String url;
  final DateTime created_at;
  final DateTime updated_at;

  HomeVideoUrlAllModel({
    required this.id,
    required this.title,
    required this.url,
    required this.created_at,
    required this.updated_at
});
}

class DonateProjectDataModel{
  final int id ;
  final String fundname;
  final String image;
  final String btnname;
  final String video;
  final String description;
  final String? hadith;
  final DateTime created_at;
  final DateTime updated_at;

  DonateProjectDataModel({
    required this.id,
    required this.fundname,
    required this.image,
    required this.btnname,
    required this.video,
    required this.description,
    this.hadith,
    required this.created_at,
    required this.updated_at,
});
}

class MemberRulesTitleModel{
  final int id ;
  final String title;
  final DateTime created_at;
  final DateTime updated_at;


  MemberRulesTitleModel({
    required this.id,
    required this.title,
    required this.created_at,
    required this.updated_at
});
}

class MemberRulesAllModel{
  final int id ;
  final int sl_number ;
  final String condition;
  final DateTime created_at;
  final DateTime updated_at;

  MemberRulesAllModel({
    required this.id,
    required this.sl_number,
    required this.condition,
    required this.created_at,
    required this.updated_at
});
}

class AddressAllModel{
  final int id ;
  final int phone;
  final int phone2;
  final String email;
  final String address;
  final DateTime created_at;
  final DateTime updated_at;

  AddressAllModel({
    required this.id,
    required this.phone,
    required this.phone2,
    required this.email,
    required this.address,
    required this.created_at,
    required this.updated_at
});
}

class AboutUsALlModel{
  final int id;
  final String poriciti;
  final String niti;
  final String  lokkho;
  final List<String>lokkho_points;
  final String kajjokrom;
  final List<String>kajjokrom_points;
  final String tohbil;
  final List<String>tohbil_points;
  final String orjon;
  final List<String>orjon_points;
  final DateTime created_at;
  final DateTime updated_at;

  AboutUsALlModel({
    required this.id,
    required this.poriciti,
    required this.niti,
    required this.lokkho,
    required this.lokkho_points,
    required this.kajjokrom,
    required this.kajjokrom_points,
    required this.tohbil,
    required this.tohbil_points,
    required this.orjon,
    required this.orjon_points,
    required this.created_at,
    required this.updated_at

});
}


class LifeTimeDonorDataModel{
  final int id;
  final String url;
  final String lifetime_member;
  final String donor_member;
  final DateTime created_at;
  final DateTime updated_at;

  LifeTimeDonorDataModel({
  required this.id,
    required this.url,
    required this.lifetime_member,
    required this.donor_member,
    required this.created_at,
    required this.updated_at,
});
}

//factory AllBlogResponseModel.fromJson(Map<String,dynamic>json){

//}


