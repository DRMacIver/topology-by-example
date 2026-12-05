import Engelking.Glossary.Ch3
import Engelking.Ch1.S1_1.I1_1_14
open Set Topology
namespace Engelking

/-! Helpers for the Sorgenfrey line. A point of the Sorgenfrey line is a real number, and its
basic neighbourhoods are the half-open intervals `[x, q[` with `q` rational. The two abbreviations
below move a set between the Sorgenfrey topology and the usual topology of `ℝ` without any
change of elements; they are needed so that Lean elaborates the topology we mean. -/

/-- The same set of reals, read with the usual topology of `ℝ`. -/
private abbrev rSet (A : Set SorgenfreyLine) : Set ℝ := A

/-- The same set of reals, read with the Sorgenfrey topology. -/
private abbrev sSet (A : Set ℝ) : Set SorgenfreyLine := A

/-- An open set `W` of the Sorgenfrey line contains some `[x, q[` around each of its points. -/
private lemma sorg_nbhd (W : Set SorgenfreyLine) (hW : IsOpen W) (x : ℝ)
    (hx : x ∈ rSet W) : ∃ q : ℚ, x < q ∧ Ico x (q : ℝ) ⊆ rSet W := by
  obtain ⟨A, hA, hWA⟩ := (isOpen_sorgenfreyLine_iff W).1 hW
  have hx' : x ∈ ⋃₀ A := by rw [← hWA]; exact hx
  obtain ⟨V, hVA, hxV⟩ := mem_sUnion.1 hx'
  obtain ⟨a, q, -, rfl⟩ := hA hVA
  refine ⟨q, hxV.2, fun z hz => ?_⟩
  have hz' : z ∈ Ico (a : ℝ) (q : ℝ) := ⟨le_trans hxV.1 hz.1, hz.2⟩
  have hz'' : z ∈ ⋃₀ A := mem_sUnion.2 ⟨_, hVA, hz'⟩
  rw [← hWA] at hz''
  exact hz''

/-- A set `W` of reals is open in the Sorgenfrey topology as soon as each of its points `y` has
some rational `r > y` with `[y, r[ ⊆ W`. -/
private lemma sorg_isOpen_of (W : Set ℝ) (hW : ∀ y ∈ W, ∃ r : ℚ, y < r ∧ Ico y (r : ℝ) ⊆ W) :
    IsOpen (sSet W) := by
  rw [isOpen_sorgenfreyLine_iff]
  refine ⟨{I | I ∈ sorgenfreyBase ∧ I ⊆ W}, fun I hI => hI.1, ?_⟩
  refine Set.ext fun (y : ℝ) => ?_
  constructor
  · intro hy
    obtain ⟨r, hyr, hsub⟩ := hW y hy
    exact mem_sUnion.2 ⟨@Ico ℝ _ y (r : ℝ), ⟨⟨y, r, hyr, rfl⟩, hsub⟩, ⟨le_rfl, hyr⟩⟩
  · intro hy
    obtain ⟨I, ⟨-, hIW⟩, hyI⟩ := mem_sUnion.1 hy
    exact hIW hyI

/-- The basic set `[x, q[` is open in the Sorgenfrey line. -/
private lemma sorg_isOpen_Ico (x : ℝ) (q : ℚ) : IsOpen (sSet (Ico x (q : ℝ))) :=
  sorg_isOpen_of _ fun _ hy => ⟨q, hy.2, fun _ hz => ⟨le_trans hy.1 hz.1, hz.2⟩⟩

/-- The basic set `[x, q[` is closed in the Sorgenfrey line: its complement is open. -/
private lemma sorg_isClosed_Ico (x : ℝ) (q : ℚ) :
    IsClosed (sSet (Ico x (q : ℝ))) := by
  refine isOpen_compl_iff.1 (sorg_isOpen_of (Ico x (q : ℝ))ᶜ fun y hy => ?_)
  by_cases h : y < x
  · obtain ⟨r, hyr, hrx⟩ := exists_rat_btwn h
    refine ⟨r, hyr, fun z hz hzI => ?_⟩
    linarith [hz.2, hzI.1]
  · have hq : (q : ℝ) ≤ y := le_of_not_gt fun hlt => hy ⟨not_lt.1 h, hlt⟩
    obtain ⟨r, hyr⟩ := exists_rat_gt y
    refine ⟨r, hyr, fun z hz hzI => ?_⟩
    linarith [hz.1, hzI.2]

/-- Singletons are closed in the Sorgenfrey line. -/
private lemma sorg_isClosed_singleton (x : ℝ) : IsClosed (sSet ({x} : Set ℝ)) := by
  refine isOpen_compl_iff.1 (sorg_isOpen_of ({x} : Set ℝ)ᶜ fun y hy => ?_)
  have hyx : y ≠ x := hy
  rcases lt_or_gt_of_ne hyx with h | h
  · obtain ⟨r, hyr, hrx⟩ := exists_rat_btwn h
    refine ⟨r, hyr, fun z hz hzx => ?_⟩
    have := Set.mem_singleton_iff.1 hzx
    linarith [hz.2]
  · obtain ⟨r, hyr⟩ := exists_rat_gt y
    refine ⟨r, hyr, fun z hz hzx => ?_⟩
    have := Set.mem_singleton_iff.1 hzx
    linarith [hz.1]

/-- The Sorgenfrey line is regular in Mathlib's sense: the basic sets are clopen. -/
private lemma sorg_regularSpace : RegularSpace SorgenfreyLine := by
  refine RegularSpace.of_exists_mem_nhds_isClosed_subset fun x s hs => ?_
  obtain ⟨O, hOs, hO, hxO⟩ := mem_nhds_iff.1 hs
  obtain ⟨q, hxq, hsub⟩ := sorg_nbhd O hO x hxO
  exact ⟨sSet (Ico x (q : ℝ)), (sorg_isOpen_Ico x q).mem_nhds ⟨le_rfl, hxq⟩,
    sorg_isClosed_Ico x q, fun z hz => hOs (hsub hz)⟩

/-- Engelking 3.8.14. The Sorgenfrey line $K$ is a Lindelöf space (in Engelking's sense, which
includes regularity). The named topology of `SorgenfreyLine` is used explicitly. -/
theorem isLindelofSpace_sorgenfreyLine : IsLindelofSpace SorgenfreyLine := by
  refine ⟨isRegularSpace_iff.2 ⟨⟨fun x => sorg_isClosed_singleton x⟩, sorg_regularSpace⟩, ?_⟩
  intro S U hU
  have hcov : (⋃ s, U s) = univ := hU.1
  -- The space `ℝ` is second countable, so its weight is at most `ℵ₀`.
  have hw : weight ℝ ≤ Cardinal.aleph0 := by
    obtain ⟨b, hbc, -, hb⟩ := TopologicalSpace.exists_countable_basis ℝ
    exact weight_le_iff.2 ⟨b, isBase_iff_isTopologicalBasis.2 hb,
      Cardinal.mk_le_aleph0_iff.2 hbc.to_subtype⟩
  -- Theorem 1.1.14 applied to the Euclidean interiors `V_s` of the sets `U_s`: countably many
  -- indices already give the same union `B`.
  obtain ⟨S0, hS0card, hS0eq⟩ := exists_subset_card_le_iUnion_eq_iUnion_of_weight_le hw
    (fun s => interior (rSet (U s))) (fun s => isOpen_interior)
  have hS0c : S0.Countable := Set.countable_coe_iff.1 (Cardinal.mk_le_aleph0_iff.1 hS0card)
  -- The points of `A = ℝ \ B` are countably many: each `x ∈ A` has a rational `r_x` and a real
  -- `q_x` with `(x, q_x) ∩ A = ∅`, so the values `r_x` are distinct.
  have H : ∀ x ∈ (⋃ s, interior (rSet (U s)))ᶜ,
      ∃ r : ℚ, ∃ q : ℝ, x < r ∧ (r : ℝ) < q ∧
        ∀ y ∈ (⋃ s, interior (rSet (U s)))ᶜ, x < y → q ≤ y := by
    intro x _
    have hxU : x ∈ ⋃ s, U s := by rw [hcov]; exact mem_univ _
    obtain ⟨s, hs⟩ := mem_iUnion.1 hxU
    obtain ⟨q, hxq, hsub⟩ := sorg_nbhd (U s) (hU.2 s) x hs
    have hIoo : Ioo x (q : ℝ) ⊆ interior (rSet (U s)) :=
      interior_maximal (fun z hz => hsub ⟨hz.1.le, hz.2⟩) isOpen_Ioo
    obtain ⟨r, hxr, hrq⟩ := exists_rat_btwn hxq
    refine ⟨r, q, hxr, hrq, fun y hy hxy => ?_⟩
    by_contra hlt
    exact hy (mem_iUnion.2 ⟨s, hIoo ⟨hxy, not_le.1 hlt⟩⟩)
  choose! f g hfg using H
  have hAc : ((⋃ s, interior (rSet (U s)))ᶜ).Countable := by
    refine Set.MapsTo.countable_of_injOn (f := f) (t := univ) (fun _ _ => mem_univ _) ?_
      Set.countable_univ
    intro x hx y hy hxy
    by_contra hne
    rcases lt_or_gt_of_ne hne with h | h
    · have h1 := (hfg x hx).2.1
      have h2 := (hfg x hx).2.2 y hy h
      have h3 := (hfg y hy).1
      have h4 : (f x : ℝ) = f y := by rw [hxy]
      linarith
    · have h1 := (hfg y hy).2.1
      have h2 := (hfg y hy).2.2 x hx h
      have h3 := (hfg x hx).1
      have h4 : (f x : ℝ) = f y := by rw [hxy]
      linarith
  -- Each point of `A` lies in some member of the cover.
  have hkcov : ∀ x ∈ (⋃ s, interior (rSet (U s)))ᶜ, ∃ s, x ∈ U s := by
    intro x _
    have hxU : x ∈ ⋃ s, U s := by rw [hcov]; exact mem_univ _
    exact mem_iUnion.1 hxU
  have hne : Nonempty S := by
    have h0 : (0 : ℝ) ∈ ⋃ s, U s := by rw [hcov]; exact mem_univ _
    obtain ⟨s, -⟩ := mem_iUnion.1 h0
    exact ⟨s⟩
  choose! k hk using hkcov
  refine ⟨S0 ∪ k '' (⋃ s, interior (rSet (U s)))ᶜ, hS0c.union (hAc.image k),
    eq_univ_of_forall fun (x : ℝ) => ?_⟩
  by_cases hx : (x : ℝ) ∈ ⋃ s, interior (rSet (U s))
  · rw [← hS0eq] at hx
    obtain ⟨s, hsS0, hxs⟩ := mem_iUnion₂.1 hx
    have hxs' : x ∈ rSet (U s) := interior_subset hxs
    exact mem_iUnion₂.2 ⟨s, mem_union_left _ hsS0, hxs'⟩
  · exact mem_iUnion₂.2 ⟨k x, mem_union_right _ (mem_image_of_mem k hx), hk x hx⟩

end Engelking
