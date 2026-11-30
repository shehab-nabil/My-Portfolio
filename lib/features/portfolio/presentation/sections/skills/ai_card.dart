import 'package:flutter/material.dart';
import 'package:my_portfolio/core/theme/app_colors.dart';
import 'package:my_portfolio/core/theme/app_text.dart';
import 'package:my_portfolio/features/portfolio/domain/entities/portfolio.dart';
import 'package:my_portfolio/features/portfolio/presentation/widgets/hover_card.dart';

class AiCard extends StatelessWidget {
  const AiCard(this.content, {super.key});

  final SkillsContent content;

  @override
  Widget build(BuildContext context) => HoverCard(
    color: AppColors.accentSoft,
    borderColor: AppColors.accentSoft,
    hoverBorderColor: AppColors.accent,
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          content.aiTitle.toUpperCase(),
          style: AppText.label(color: AppColors.onAccentSoft),
        ),
        const SizedBox(height: 14),
        Text(
          content.aiHeadline,
          style: AppText.heading(19, color: AppColors.onAccentSoft),
        ),
        for (final area in content.aiAreas) ...[
          const SizedBox(height: 12),
          Text(
            area.label,
            style: AppText.body(
              weight: FontWeight.w600,
              color: AppColors.onAccentSoft,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            area.value,
            style: AppText.body(size: 15, color: AppColors.onAccentSoft),
          ),
        ],
      ],
    ),
  );
}
