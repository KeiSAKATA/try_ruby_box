module ApplicationHelper
	def eval_in_box(box, code)
		box.eval(code)
	end
end
