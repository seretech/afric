import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'txt.dart';

class Edt extends StatefulWidget {
  final String? title;
  final FocusNode? focusNode;
  final bool isTitle;
  final bool isDate;
  final bool enabled;
  final String? hint;
  final TextAlign? textAlign;
  final Widget? suffix;
  final Function(String)? onChanged;
  final Widget? prefix;
  final bool isPassword;
  final VoidCallback? onTap;
  final TextInputType? keyboardType;
  final bool isVisible;
  final int? max;
  final int? lines;
  final TextEditingController controller;
  final Widget? topTitle;
  final String? bottomTitle;
  final TextAlign? bottomTitleAlign;
  final bool? readOnly;
  final Color? suffixColor;
  final Color? cursorColor;
  final void Function()? onTapTextField;
  final List<TextInputFormatter>? inputFormat;

  const Edt({
    super.key,
    this.title,
    this.focusNode,
    this.onChanged,
    this.hint,
    this.keyboardType,
    this.enabled = true,
    this.isPassword = false,
    this.isVisible = false,
    this.max = 256,
    this.lines = 1,
    this.suffix,
    this.prefix,
    this.suffixColor,
    this.isTitle = true,
    this.isDate= false,
    required this.controller,
    this.onTap,
    this.textAlign,
    this.topTitle,
    this.bottomTitle,
    this.bottomTitleAlign,
    this.readOnly = false,
    this.onTapTextField,
    this.cursorColor,
    this.inputFormat,
  });

  @override
  State<Edt> createState() => _State();

}

class _State extends State<Edt> {

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: 4,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (widget.isTitle)
          Row(
            children: [
              Expanded(
                child: Txt(
                  title: widget.title ?? '',
                  size: 14,
                ),
              ),
              widget.topTitle ?? Container()
            ],
          ),
        TextField(
          controller: widget.controller,
          enabled: widget.enabled,
          focusNode: widget.focusNode,
          onChanged: widget.onChanged,
          keyboardType: widget.keyboardType ?? TextInputType.text,
          maxLength: widget.max,
          maxLines: widget.lines,
          cursorColor: widget.cursorColor ?? Colors.black,
          inputFormatters: widget.inputFormat ?? [],
          style: const TextStyle(
            color: Colors.black,
            fontSize: 14,
            fontWeight: FontWeight.w400,
          ),
          textAlign: widget.textAlign ?? TextAlign.start,
          onTapOutside: (v){
            if(widget.focusNode != null){
              widget.focusNode!.unfocus();
              SystemChannels.textInput.invokeMethod('TextInput.hide');
            }
          },
          decoration: InputDecoration(
            counterText: "",
            filled: true,
            fillColor: Colors.white,
            hintText: widget.hint,
            hintStyle: const TextStyle(
              color: Colors.grey,
              fontSize: 14,
              fontWeight: FontWeight.w400,
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: BorderSide(
                color:  Colors.grey.withValues(alpha: .2),
              ),
            ),
            disabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: BorderSide(
                color: Colors.grey.withValues(alpha: .5),
              ),
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: BorderSide(
                color: Colors.grey.withValues(alpha: .5),
              ),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: BorderSide(
                color: Colors.green.withValues(alpha: .8),
              ),
            ),
          ),
        ),
      ],
    );
  }


}
