import 'package:go_router/go_router.dart';
import 'package:navigator_project/Routers/router.dart';
import 'package:navigator_project/authservice.dart';
import 'package:navigator_project/details.dart';
import 'package:navigator_project/homeScreen.dart';
import 'package:navigator_project/login.dart';


class RouterPage{
  final GoRouter router = GoRouter(
    redirect:(context,state){
      final logedIn = state.matchedLocation == AppRouter.login;
      if(!AuthService.isLoggedIn){
        return logedIn ? null : AppRouter.login;
      }
      if(logedIn){
        return AppRouter.home;
      }

      return null;
    },
      routes:[
        GoRoute(path: AppRouter.login,
          name: AppRouter.login,
          builder: (context,state)=>loginScreen(),

        ),
        GoRoute(
          path:AppRouter.home,
          name: AppRouter.home,
          builder: (context,state)=> homeScreen(),
        ),
        GoRoute(
          path:AppRouter.details,
          name: AppRouter.details,
          builder: (context,state){
            final title = state.uri.queryParameters["title"]??"no title";
            final author = state.uri.queryParameters["author"]??"no author";
            final id = state.uri.queryParameters["id"]??"no id";
            final detail= state.uri.queryParameters["detail"]??"no details";

            return details(titless: title,authorss: author,idss: int.parse(id),detailss: detail,);
          },
        ),
      ] );

}