import Engelking.Glossary.Ch3
import Engelking.Ch3.S3_1.I3_1_5
import Engelking.Ch3.S3_3.I3_3_2
open Set Topology
namespace Engelking

universe u

/-- Auxiliary: a base at `x` is a family of open sets whose intersection is `{x}`. Points other
than `x` are separated from `x` by a neighbourhood, which contains some member of the base. -/
private theorem isBaseAt_family {X : Type u} [TopologicalSpace X] [T2Space X] {x : X}
    {B : Set (Set X)} (hB : IsBaseAt x B) :
    (∀ U ∈ B, IsOpen U) ∧ B.Nonempty ∧ ⋂₀ B = {x} := by
  refine ⟨fun U hU => (hB.1 U hU).1, ?_, ?_⟩
  · obtain ⟨U, hU, -⟩ := hB.2 univ ⟨isOpen_univ, mem_univ x⟩
    exact ⟨U, hU⟩
  · apply Set.Subset.antisymm
    · intro y hy
      by_contra hyx
      have hxy : y ≠ x := by simpa using hyx
      obtain ⟨W, hW, -, hWV⟩ := hB.2 {z : X | z ≠ y} ⟨isOpen_ne, fun h => hxy h.symm⟩
      exact hWV (hy W hW) rfl
    · intro y hy
      rw [mem_singleton_iff.1 hy]
      exact fun U hU => (hB.1 U hU).2

/-- Auxiliary: the local compactness step of 3.3.4. A family `𝒰` of open sets with intersection
`{x}` yields a base at `x` of size at most `|𝒰|`. Shrink each member to an open set whose closure
is compact and lies inside it (3.3.2); then the finite intersections of the shrunken sets form a
base (by 3.1.5 applied to the closures). If `𝒰` is finite, `x` is isolated. -/
private theorem charAt_le_mk_of_family {X : Type u} [TopologicalSpace X]
    (hX : IsLocallyCompactSpace X) {x : X} {𝒰 : Set (Set X)} (hop : ∀ U ∈ 𝒰, IsOpen U)
    (hne : 𝒰.Nonempty) (hsing : ⋂₀ 𝒰 = {x}) : charAt x ≤ Cardinal.mk 𝒰 := by
  have hx0 : x ∈ ⋂₀ 𝒰 := by
    rw [hsing]
    exact mem_singleton x
  have hAcpt : IsCompactSpace ↥({x} : Set X) :=
    isCompactSpace_iff.2 ⟨inferInstance, isCompact_iff_compactSpace.1 isCompact_singleton⟩
  have hshrink : ∀ V : 𝒰, ∃ U : Set X, IsOpen U ∧ ({x} : Set X) ⊆ U ∧ closure U ⊆ V.1 ∧
      IsCompactSpace ↥(closure U) :=
    fun V => exists_isOpen_subset_closure_subset_of_isLocallyCompactSpace_isCompactSpace hX
      hAcpt (hop V.1 V.2) (singleton_subset_iff.2 (hx0 V.1 V.2))
  choose U hUo hxU hUcl hUcpt using hshrink
  have hxU' : ∀ V, x ∈ U V := fun V => hxU V (mem_singleton x)
  have hbase : IsBaseAt x (range fun T : Finset 𝒰 => ⋂ s ∈ T, U s) := by
    refine ⟨?_, ?_⟩
    · rintro _ ⟨T, rfl⟩
      exact ⟨isOpen_biInter_finset fun s _ => hUo s, mem_iInter₂.2 fun s _ => hxU' s⟩
    · intro V hV
      obtain ⟨s0, hs0⟩ := hne
      have hcpt : ∃ s₀ : 𝒰, IsCompact (closure (U s₀)) :=
        ⟨⟨s0, hs0⟩, isCompact_iff_compactSpace.2 (isCompactSpace_iff.1 (hUcpt ⟨s0, hs0⟩)).2⟩
      have hsubV : (⋂ s : 𝒰, closure (U s)) ⊆ V := by
        intro y hy
        have h1 : y ∈ ⋂ s : 𝒰, (s : Set X) :=
          mem_iInter.2 fun s => hUcl s (mem_iInter.1 hy s)
        have h2 : y ∈ ⋂₀ 𝒰 := by
          rw [sInter_eq_iInter]
          exact h1
        rw [hsing, mem_singleton_iff] at h2
        rw [h2]
        exact hV.2
      obtain ⟨T, hT⟩ := exists_finset_iInter_subset_of_isCompact_member hV.1
        (fun s : 𝒰 => closure (U s)) (fun s => isClosed_closure) hcpt hsubV
      refine ⟨⋂ s ∈ T, U s, ⟨T, rfl⟩, mem_iInter₂.2 fun s _ => hxU' s, fun y hy => hT ?_⟩
      exact mem_iInter₂.2 fun s hs => subset_closure (mem_iInter₂.1 hy s hs)
  by_cases hfin : 𝒰.Finite
  · have hopen : IsOpen ({x} : Set X) := by
      rw [← hsing]
      exact hfin.isOpen_sInter hop
    have hB : IsBaseAt x ({{x}} : Set (Set X)) := by
      refine ⟨fun W hW => ?_, fun V hV => ⟨{x}, mem_singleton _, mem_singleton x,
        singleton_subset_iff.2 hV.2⟩⟩
      rw [mem_singleton_iff.1 hW]
      exact ⟨hopen, mem_singleton x⟩
    refine charAt_le_iff.2 ⟨{{x}}, hB, ?_⟩
    rw [Cardinal.mk_singleton]
    exact Cardinal.one_le_iff_ne_zero.2 (Cardinal.mk_ne_zero_iff.2 hne.to_subtype)
  · have hinf : Infinite ↥𝒰 := Set.infinite_coe_iff.2 hfin
    refine charAt_le_iff.2 ⟨_, hbase, ?_⟩
    calc Cardinal.mk (range fun T : Finset 𝒰 => ⋂ s ∈ T, U s)
        ≤ Cardinal.mk (Finset 𝒰) := Cardinal.mk_range_le
      _ = Cardinal.mk 𝒰 := Cardinal.mk_finset_of_infinite _

/-- Engelking 3.3.4. In a locally compact space, the character of a point `x` equals the least
cardinal `|𝒰|` over all nonempty families `𝒰` of open sets whose intersection is `{x}`.
Degenerate-case note (D7): the book does not say what the intersection of the empty family is,
so the family is required to be nonempty. This only matters when `X` is a single point.
Hausdorff note: the book's locally compact notion (3.3.D.locally-compact) asks that the closures
of the neighbourhoods be compact in the book's sense, which includes the Hausdorff clause. The glossary
`IsLocallyCompactSpace` keeps only quasi-compactness of the closures, so `[T2Space X]` is assumed
here to restore that clause. The book's Theorem 3.3.1 makes this assumption redundant for
locally compact spaces. Without it the statement fails on the two-point indiscrete space. -/
theorem charAt_eq_sInf_card_open_family_sInter_eq_singleton
    {X : Type u} [TopologicalSpace X] [T2Space X] (hX : IsLocallyCompactSpace X) (x : X) :
    charAt x = sInf {κ : Cardinal.{u} |
      ∃ 𝒰 : Set (Set X), (∀ U ∈ 𝒰, IsOpen U) ∧ 𝒰.Nonempty ∧ ⋂₀ 𝒰 = {x} ∧
        κ = Cardinal.mk 𝒰} := by
  obtain ⟨B, hB, e⟩ := exists_isBaseAt_mk_eq_charAt x
  obtain ⟨hop, hne, hsing⟩ := isBaseAt_family hB
  apply le_antisymm
  · refine le_csInf ⟨Cardinal.mk B, B, hop, hne, hsing, rfl⟩ ?_
    rintro κ ⟨𝒰, h1, h2, h3, rfl⟩
    exact charAt_le_mk_of_family hX h1 h2 h3
  · rw [← e]
    exact csInf_le' ⟨B, hop, hne, hsing, rfl⟩

end Engelking
