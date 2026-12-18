package com.rjv.erp;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;

import com.rjv.erp.accounts.UserAccountRepository;

@Controller
public class HomeController {
	
	private final UserAccountRepository users;
	
	public HomeController(UserAccountRepository users) {
		this.users = users;
	}
	
	@GetMapping("/")
	public String home(Model model) {
		model.addAttribute("userCount", users.count());
		return "home";
	}
}
