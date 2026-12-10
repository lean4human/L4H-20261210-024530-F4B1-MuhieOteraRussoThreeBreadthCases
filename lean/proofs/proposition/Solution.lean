-- trureturing-ref: 60e05b8f00446405fcf3d4251896a4c004852ef7
import Target
import D5.S3.FiniteGroups.Partitions.MuhieOteraRussoBreadth

open D5.S3.FiniteGroups.MuhieOteraRussoBreadth

theorem wishpool_solution : wishpool_target_prop := by
  intro G _ _ h
  change Nat.card G ≤ globalBreadth G * (globalBreadth G + 1)
  refine card_le_globalBreadth_of_three_families (G := G) ?_
  rcases h with ⟨⟨partition⟩, hp⟩ | hHughes | hFrobenius
  · exact Or.inl
      ⟨⟨⟨partition.members, partition.member_ne_bot, partition.exists_distinct,
          partition.unique_member⟩⟩, hp⟩
  · exact Or.inr (Or.inl hHughes)
  · exact Or.inr (Or.inr hFrobenius)
