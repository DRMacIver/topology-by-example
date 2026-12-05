import Engelking.Glossary.Ch3
import Engelking.Ch3.S3_1.I3_1_3

open Set Topology

namespace Engelking

universe u

/-- Pointwise separation implies the separation of a compact set from an arbitrary set `B`:
if each point of the compact set `A` has an open neighbourhood disjoint from an open set around
`B`, finitely many such neighbourhoods cover `A`, and their union and the intersection of the
corresponding `B`-neighbourhoods are the required sets. -/
private lemma separated_of_pointwise {X : Type u} [TopologicalSpace X] {A B : Set X}
    (hA : IsCompact A)
    (H : ∀ x ∈ A, ∃ U V : Set X, IsOpen U ∧ IsOpen V ∧ x ∈ U ∧ B ⊆ V ∧ U ∩ V = ∅) :
    ∃ U V : Set X, IsOpen U ∧ IsOpen V ∧ A ⊆ U ∧ B ⊆ V ∧ U ∩ V = ∅ := by
  choose! U V hUo hVo hxU hBV hUV using H
  have hcov : A ⊆ ⋃ s : A, U (s : X) := fun x hx => mem_iUnion.2 ⟨⟨x, hx⟩, hxU x hx⟩
  obtain ⟨T, hTfin, hTcov⟩ :=
    isCompact_exists_finite_subcover hA (fun s : A => U (s : X)) (fun s => hUo s s.2) hcov
  refine ⟨⋃ s ∈ T, U (s : X), ⋂ s ∈ T, V (s : X), ?_, hTfin.isOpen_biInter ?_, hTcov, ?_, ?_⟩
  · exact isOpen_biUnion fun s _ => hUo s s.2
  · exact fun s _ => hVo s s.2
  · exact subset_iInter₂ fun s hs => hBV s s.2
  · refine Set.eq_empty_iff_forall_notMem.2 fun x hx => ?_
    obtain ⟨hx1, hx2⟩ := hx
    obtain ⟨s, hsT, hxs⟩ := mem_iUnion₂.1 hx1
    have hxV : x ∈ V (s : X) := mem_iInter₂.1 hx2 s hsT
    exact (Set.eq_empty_iff_forall_notMem.1 (hUV s s.2)) x ⟨hxs, hxV⟩

/-- Engelking 3.1.6. A compact set and a disjoint closed set can be separated by disjoint open
sets in a regular space: if `A` is compact, `B` is closed and `A ∩ B = ∅`, then there are open sets
`U ⊇ A` and `V ⊇ B` with `U ∩ V = ∅`. -/
theorem isCompact_isClosed_separated_of_isRegularSpace {X : Type u} [TopologicalSpace X]
    (hX : IsRegularSpace X) {A B : Set X} (hA : IsCompact A) (hB : IsClosed B) (hAB : A ∩ B = ∅) :
    ∃ U V : Set X, IsOpen U ∧ IsOpen V ∧ A ⊆ U ∧ B ⊆ V ∧ U ∩ V = ∅ := by
  unfold IsRegularSpace at hX
  refine separated_of_pointwise hA fun x hx => ?_
  have hxB : x ∉ B := fun h => (Set.eq_empty_iff_forall_notMem.1 hAB) x ⟨hx, h⟩
  obtain ⟨U₁, U₂, h1, h2, hx1, hB2, hd⟩ := hX.2 x B hB hxB
  exact ⟨U₁, U₂, h1, h2, hx1, hB2, hd⟩

/-- Engelking 3.1.6. The same separation holds in a Hausdorff space when both sets are compact:
if `A` and `B` are disjoint compact sets in a Hausdorff space, there are disjoint open sets
`U ⊇ A` and `V ⊇ B`. No regularity is assumed. -/
theorem isCompact_isCompact_separated_of_t2Space {X : Type u} [TopologicalSpace X] [T2Space X]
    {A B : Set X} (hA : IsCompact A) (hB : IsCompact B) (hAB : A ∩ B = ∅) :
    ∃ U V : Set X, IsOpen U ∧ IsOpen V ∧ A ⊆ U ∧ B ⊆ V ∧ U ∩ V = ∅ := by
  refine separated_of_pointwise hA fun x hx => ?_
  have hxB : x ∉ B := fun h => (Set.eq_empty_iff_forall_notMem.1 hAB) x ⟨hx, h⟩
  -- One-point observation: a compact set and a point outside it are separated in a Hausdorff space.
  obtain ⟨W, W', hW, hW', hBW, hxW', hd⟩ := hB.separation_of_notMem hxB
  exact ⟨W', W, hW', hW, hxW', hBW, Set.disjoint_iff_inter_eq_empty.1 hd.symm⟩

end Engelking
