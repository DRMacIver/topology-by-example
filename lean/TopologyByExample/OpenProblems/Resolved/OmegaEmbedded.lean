/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ2
import TopologyByExample.Spaces.OmegaOne
import TopologyByExample.Theorems.PSpaces
import Mathlib.SetTheory.Cardinal.Cofinality.Club

/-!
# Function spaces of Lindelöf P-spaces in Lindelöf spaces

Let `X` be an uncountable Lindelöf Tychonoff P-space. There are `ω₁` disjoint nonempty clopen
subsets `W a` of `X`; choose points `c a ∈ W a`. By Lindelöfness there is a point `p` such that for
all neighbourhoods `U` of `p` the set of `a` with `c a ∈ U` is stationary. For countable `t ⊆ ω₁`
let `chi t` be the indicator function of the clopen set `⋃ a ∈ t, W a`.

Suppose that `C_p(X)` is embedded in a Lindelöf regular space `Y`. A recursion of length `ω₁` gives
countable sets `s a`, coherent on an increasing family of countable sets, such that `a ∈ s a` for a
closed unbounded set of `a`, and a point `y ∈ Y` which for all `a` is in the closure of functions
that are close to `chi (s a)` at the points `c a` and `p`. If `y` is in the closure of a countable
set `A` of functions, then the functions in `A` are constant on a neighbourhood of `p`, which
contains one of these points `c a`. This is a contradiction.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Topology TopologicalSpace
open Cardinal hiding univ
open scoped Ordinal

namespace TopologyByExample.OpenProblems.Resolved.OmegaEmbedded

/-! ### Closed unbounded sets -/

private theorem cof_ne : Order.cof OmegaOne ≠ ℵ₀ := by
  change Order.cof (Ordinal.omega 1).ToType ≠ ℵ₀
  rw [Ordinal.cof_toType, Cardinal.cof_omega_one]
  exact aleph0_lt_aleph_one.ne'

private theorem club_closed {f : OmegaOne → Set OmegaOne} (hf : ∀ a, (f a).Countable) :
    IsClub {a : OmegaOne | ∀ b < a, f b ⊆ Iio a} := by
  let : IsRegularCardinalOrder OmegaOne := ⟨by
    change typeLT (Ordinal.omega 1 : Ordinal.{0}).ToType ≤
      (Order.cof (Ordinal.omega 1 : Ordinal.{0}).ToType).ord
    rw [Ordinal.type_toType, Ordinal.cof_toType, Cardinal.cof_omega_one]
    simp⟩
  choose g hg using fun a ↦ OmegaOne.bddAbove_of_countable (hf a)
  have h : IsClub {a : OmegaOne | ∀ b < a, a ∈ Ioi (g b)} :=
    IsClub.diag cof_ne fun a ↦ isClub_Ioi (g a)
  refine ⟨?_, ?_⟩
  · intro t ht h0 _ a ha b hb d hd
    obtain ⟨c, hc, hbc, -⟩ := ha.exists_between hb
    exact ((show ∀ b < c, f b ⊆ Iio c from ht hc) b hbc hd).trans_le (ha.1 hc)
  · exact h.isCofinal.mono fun a ha b hb d hd ↦
      (hg b hd).trans_lt ((show ∀ b < a, a ∈ Ioi (g b) from ha) b hb)

/-! ### The recursion -/

section Recursion

variable (Φ : Set OmegaOne → OmegaOne → Set OmegaOne)

/-- The recursion for the coherent family (first component) and the sets on which it is decided
(second component). -/
private noncomputable def st : OmegaOne → Set OmegaOne × Set OmegaOne :=
  WellFounded.fix (r := ((· < ·) : OmegaOne → OmegaOne → Prop)) wellFounded_lt fun a ih ↦
    ((⋃ b : Iio a, (ih b.val b.property).1) ∪ ({a} \ ⋃ b : Iio a, (ih b.val b.property).2),
      (⋃ b : Iio a, (ih b.val b.property).2) ∪ {a} ∪
        Φ ((⋃ b : Iio a, (ih b.val b.property).1) ∪
          ({a} \ ⋃ b : Iio a, (ih b.val b.property).2)) a)

private theorem st_fst (a : OmegaOne) : (st Φ a).1 =
    (⋃ b : Iio a, (st Φ b.val).1) ∪ ({a} \ ⋃ b : Iio a, (st Φ b.val).2) := by
  rw [st, WellFounded.fix_eq]

private theorem st_snd (a : OmegaOne) : (st Φ a).2 =
    (⋃ b : Iio a, (st Φ b.val).2) ∪ {a} ∪ Φ (st Φ a).1 a := by
  rw [st_fst, st, WellFounded.fix_eq]

private theorem fst_mono {a b : OmegaOne} (h : a ≤ b) : (st Φ a).1 ⊆ (st Φ b).1 := by
  rcases h.eq_or_lt with rfl | h
  · exact Subset.rfl
  rw [st_fst Φ b]
  exact subset_union_of_subset_left (subset_iUnion (fun b : Iio b ↦ (st Φ b.val).1) ⟨a, h⟩) _

private theorem snd_mono {a b : OmegaOne} (h : a ≤ b) : (st Φ a).2 ⊆ (st Φ b).2 := by
  rcases h.eq_or_lt with rfl | h
  · exact Subset.rfl
  rw [st_snd Φ b]
  exact subset_union_of_subset_left (subset_union_of_subset_left
    (subset_iUnion (fun b : Iio b ↦ (st Φ b.val).2) ⟨a, h⟩) _) _

private theorem countable_st (hΦ : ∀ t a, t.Countable → (Φ t a).Countable) (a : OmegaOne) :
    (st Φ a).1.Countable ∧ (st Φ a).2.Countable := by
  induction a using WellFoundedLT.induction with
  | ind a ih =>
    have := (OmegaOne.countable_Iio a).to_subtype
    have h1 : (st Φ a).1.Countable := by
      rw [st_fst]
      exact (countable_iUnion fun b : Iio a ↦ (ih b.val b.property).1).union
        ((countable_singleton a).mono sdiff_subset)
    refine ⟨h1, ?_⟩
    rw [st_snd]
    exact ((countable_iUnion fun b : Iio a ↦ (ih b.val b.property).2).union
      (countable_singleton a)).union (hΦ _ _ h1)

private theorem coherent {a b : OmegaOne} (h : a ≤ b) {d : OmegaOne} (hd : d ∈ (st Φ b).1)
    (hda : d ∈ (st Φ a).2) : d ∈ (st Φ a).1 := by
  induction b using WellFoundedLT.induction with
  | ind b ih =>
    rcases h.eq_or_lt with rfl | hab
    · exact hd
    rw [st_fst] at hd
    rcases hd with hd | ⟨rfl, hd⟩
    · obtain ⟨⟨c, hc⟩, hd⟩ := mem_iUnion.mp hd
      rcases le_total a c with hac | hca
      · exact ih c hc hac hd
      · exact fst_mono Φ hca hd
    · exact (hd (mem_iUnion.mpr ⟨⟨a, hab⟩, hda⟩)).elim

private theorem mem_of_closed {a : OmegaOne} (h : ∀ b < a, (st Φ b).2 ⊆ Iio a) :
    a ∈ (st Φ a).1 := by
  rw [st_fst]
  refine Or.inr ⟨rfl, fun ha ↦ ?_⟩
  obtain ⟨⟨b, hb⟩, ha⟩ := mem_iUnion.mp ha
  exact lt_irrefl a (h b hb ha)

end Recursion

/-! ### Clopen sets and indicator functions -/

variable {X : Type} [TopologicalSpace X]

/-- An uncountable Lindelöf regular P-space has `ω₁` disjoint nonempty clopen sets. -/
private theorem exists_family [T35Space X] [LindelofSpace X] [PSpace X] (hX : ¬ Countable X) :
    ∃ W : OmegaOne → Set X, (∀ a, IsClopen (W a)) ∧ (∀ a, (W a).Nonempty) ∧
      ∀ a b, a ≠ b → Disjoint (W a) (W b) := by
  classical
  obtain ⟨q, hq⟩ : ∃ q : X, ¬ IsOpen {q} := by
    by_contra! h
    have : DiscreteTopology X := discreteTopology_iff_isOpen_singleton.mpr h
    exact hX (countable_of_Lindelof_of_discrete)
  have hstep (O : Set X) : ∃ V : Set X, IsClopen O → q ∈ O →
      IsClopen V ∧ V.Nonempty ∧ V ⊆ O ∧ q ∉ V := by
    by_cases h : IsClopen O ∧ q ∈ O
    · obtain ⟨x, hxO, hx⟩ : ∃ x ∈ O, x ≠ q := by
        by_contra! hn
        exact hq ((show O = {q} from Subset.antisymm hn (singleton_subset_iff.mpr h.2)) ▸ h.1.2)
      obtain ⟨V, hV, hxV, hVO⟩ := PSpace.exists_isClopen_subset (x := x) (U := O ∩ {q}ᶜ)
        ((h.1.2.inter isOpen_compl_singleton).mem_nhds ⟨hxO, hx⟩)
      exact ⟨V, fun _ _ ↦ ⟨hV, ⟨x, hxV⟩, hVO.trans inter_subset_left, fun hqV ↦ (hVO hqV).2 rfl⟩⟩
    · exact ⟨∅, fun h1 h2 ↦ (h ⟨h1, h2⟩).elim⟩
  choose next hnext using hstep
  let W : OmegaOne → Set X :=
    WellFounded.fix (r := ((· < ·) : OmegaOne → OmegaOne → Prop)) wellFounded_lt fun a ih ↦
      next (⋃ b : Iio a, ih b.val b.property)ᶜ
  have hW (a : OmegaOne) : W a = next (⋃ b : Iio a, W b.val)ᶜ := by
    simp only [W]
    rw [WellFounded.fix_eq]
  have key (a : OmegaOne) : IsClopen (W a) ∧ (W a).Nonempty ∧ W a ⊆ (⋃ b : Iio a, W b.val)ᶜ ∧
      q ∉ W a := by
    induction a using WellFoundedLT.induction with
    | ind a ih =>
      have := (OmegaOne.countable_Iio a).to_subtype
      have h1 : IsClopen (⋃ b : Iio a, W b.val)ᶜ := by
        refine IsClopen.compl ⟨?_, isOpen_iUnion fun b ↦ (ih b.val b.property).1.2⟩
        rw [← isOpen_compl_iff, compl_iUnion]
        exact PSpace.isOpen_iInter _ fun b ↦ (ih b.val b.property).1.compl.2
      have h2 : q ∈ (⋃ b : Iio a, W b.val)ᶜ := by
        rw [compl_iUnion]
        exact mem_iInter.mpr fun b ↦ (ih b.val b.property).2.2.2
      rw [hW a]
      exact hnext _ h1 h2
  refine ⟨W, fun a ↦ (key a).1, fun a ↦ (key a).2.1, fun a b hab ↦ ?_⟩
  wlog h : a < b generalizing a b
  · exact (this b a hab.symm (hab.lt_or_gt.resolve_left h)).symm
  refine disjoint_left.mpr fun x hx hx' ↦ (key b).2.2.1 hx' (mem_iUnion.mpr ⟨⟨a, h⟩, hx⟩)

section Main

variable [PSpace X] {W : OmegaOne → Set X}

private theorem isClopen_union (hW : ∀ a, IsClopen (W a)) {t : Set OmegaOne} (ht : t.Countable) :
    IsClopen (⋃ a ∈ t, W a) := by
  have := ht.to_subtype
  refine ⟨?_, isOpen_biUnion fun a _ ↦ (hW a).2⟩
  rw [← isOpen_compl_iff, biUnion_eq_iUnion, compl_iUnion]
  exact PSpace.isOpen_iInter _ fun b ↦ (hW b.val).compl.2

open Classical in
/-- The indicator function of the union of the sets with indices in a countable set. -/
private noncomputable def chi (hW : ∀ a, IsClopen (W a)) (t : Set OmegaOne) : CpSpace X :=
  ⟨if t.Countable then (⋃ a ∈ t, W a).indicator 1 else 0, by
    split_ifs with h
    · exact (isClopen_union hW h).continuous_indicator continuous_one
    · exact continuous_zero⟩

private theorem chi_of_mem (hW : ∀ a, IsClopen (W a)) {t : Set OmegaOne} (ht : t.Countable)
    {a : OmegaOne} (ha : a ∈ t) {x : X} (hx : x ∈ W a) : (chi hW t).val x = 1 := by
  simp only [chi, ht, ite_true]
  exact indicator_of_mem (mem_biUnion ha hx) _

private theorem chi_of_notMem (hW : ∀ a, IsClopen (W a)) {t : Set OmegaOne} {x : X}
    (h : ∀ a ∈ t, x ∉ W a) : (chi hW t).val x = 0 := by
  by_cases ht : t.Countable
  · simp only [chi, ht, ite_true]
    refine indicator_of_notMem (fun hx ↦ ?_) _
    obtain ⟨a, ha, hx⟩ := mem_iUnion₂.mp hx
    exact h a ha hx
  · simp only [chi, ht, ite_false, Pi.zero_apply]

/-- Basic neighbourhoods of an indicator function are decided by finitely many indices. -/
private theorem exists_support (hW : ∀ a, IsClopen (W a))
    (hd : ∀ a b, a ≠ b → Disjoint (W a) (W b)) {t : Set OmegaOne} (ht : t.Countable)
    {O : Set (CpSpace X)} (hO : IsOpen O) (h : chi hW t ∈ O) :
    ∃ F : Set OmegaOne, F.Finite ∧ ∀ r : Set OmegaOne, r.Countable →
      (∀ a ∈ F, a ∈ r ↔ a ∈ t) → chi hW r ∈ O := by
  obtain ⟨V, hV, rfl⟩ := isOpen_induced_iff.mp hO
  obtain ⟨I, u, hu, hs⟩ := isOpen_pi_iff.mp hV _ h
  refine ⟨⋃ x ∈ I, {a | x ∈ W a}, I.finite_toSet.biUnion fun x _ ↦ ?_, fun r hr hrt ↦
    hs fun x hx ↦ ?_⟩
  · refine Set.Subsingleton.finite fun a ha b hb ↦ ?_
    by_contra hab
    exact disjoint_left.mp (hd a b hab) ha hb
  · have h1 := (hu x hx).2
    suffices (chi hW r).val x = (chi hW t).val x by rwa [this]
    by_cases hx' : ∃ a, x ∈ W a
    · obtain ⟨a, ha⟩ := hx'
      have hiff := hrt a (mem_biUnion hx ha)
      by_cases hat : a ∈ t
      · rw [chi_of_mem hW ht hat ha, chi_of_mem hW hr (hiff.mpr hat) ha]
      · have hn (b : OmegaOne) (hb : x ∈ W b) : b = a := by
          by_contra hab
          exact disjoint_left.mp (hd b a hab) hb ha
        rw [chi_of_notMem hW fun b hb hxb ↦ hat (hn b hxb ▸ hb),
          chi_of_notMem hW fun b hb hxb ↦ hat (hiff.mp (hn b hxb ▸ hb))]
    · rw [chi_of_notMem hW fun b _ hxb ↦ hx' ⟨b, hxb⟩, chi_of_notMem hW fun b _ hxb ↦ hx' ⟨b, hxb⟩]

omit [PSpace X] in
/-- In a Lindelöf space there is a point near which stationarily many of given points lie. -/
private theorem exists_point [LindelofSpace X] (c : OmegaOne → X) :
    ∃ p : X, ∀ U ∈ 𝓝 p, IsStationary {a | c a ∈ U} := by
  by_contra! h
  choose U hU hn using h
  obtain ⟨t, ht, hcov⟩ := LindelofSpace.elim_nhds_subcover U hU
  have := ht.to_subtype
  have h1 : IsStationary (⋃ x : t, {a | c a ∈ U x.val}) := by
    convert IsStationary.univ (α := OmegaOne)
    refine eq_univ_of_forall fun a ↦ ?_
    obtain ⟨x, hx, ha⟩ := mem_iUnion₂.mp (hcov ▸ mem_univ (c a) : c a ∈ ⋃ x ∈ t, U x)
    exact mem_iUnion.mpr ⟨⟨x, hx⟩, ha⟩
  obtain ⟨x, hx⟩ := (isStationary_iUnion_iff_of_countable cof_ne).mp h1
  exact hn _ hx

/-- The main argument. -/
private theorem main [LindelofSpace X] (hW : ∀ a, IsClopen (W a)) (hne : ∀ a, (W a).Nonempty)
    (hd : ∀ a b, a ≠ b → Disjoint (W a) (W b)) {Y : Type} [TopologicalSpace Y] [T35Space Y]
    [LindelofSpace Y] {e : CpSpace X → Y} (he : IsEmbedding e)
    (ho : QagtPartQ2.IsOmegaEmbedded (range e)) : False := by
  choose c hc using hne
  obtain ⟨p, hp⟩ := exists_point c
  have hpW (a : OmegaOne) : p ∉ W a := by
    intro hpa
    obtain ⟨b, hb, hab⟩ := hp _ ((hW a).2.mem_nhds hpa) (isClub_Ioi a)
    exact disjoint_left.mp (hd a b hab.ne) hb (hc b)
  have hcW {a b : OmegaOne} (h : c a ∈ W b) : b = a := by
    by_contra hab
    exact disjoint_left.mp (hd b a hab) h (hc a)
  have hev (x : X) : Continuous fun z : CpSpace X ↦ z.val x :=
    (continuous_apply x).comp continuous_subtypeVal
  have hO (t : Set OmegaOne) (a : OmegaOne) : ∃ O O' : Set Y, IsOpen O ∧ IsOpen O' ∧
      e (chi hW t) ∈ O' ∧ closure O' ⊆ O ∧ ∀ z, e z ∈ O →
        |z.val (c a) - (chi hW t).val (c a)| < 1 / 2 ∧ |z.val p - (chi hW t).val p| < 1 / 2 := by
    have h1 (x : X) : IsOpen {z : CpSpace X | |z.val x - (chi hW t).val x| < 1 / 2} :=
      isOpen_lt ((hev x).sub continuous_const).abs continuous_const
    obtain ⟨O, hO, hO1⟩ := he.isInducing.isOpen_iff.mp ((h1 (c a)).inter (h1 p))
    have h2 : e (chi hW t) ∈ O := by
      change chi hW t ∈ e ⁻¹' O
      rw [hO1]
      constructor <;> simp
    obtain ⟨O', ⟨h3, h4⟩, h5⟩ :=
      ((nhds_basis_opens (e (chi hW t))).nhds_closure.mem_iff).mp (hO.mem_nhds h2)
    refine ⟨O, O', hO, h4, h3, h5, fun z hz ↦ ?_⟩
    have : z ∈ e ⁻¹' O := hz
    rwa [hO1] at this
  choose O O' hOo hO'o hmem hcl hval using hO
  have hF (t : Set OmegaOne) (a : OmegaOne) : ∃ F : Set OmegaOne, F.Countable ∧
      (t.Countable → ∀ r : Set OmegaOne, r.Countable → (∀ b ∈ F, b ∈ r ↔ b ∈ t) →
        e (chi hW r) ∈ O' t a) := by
    by_cases ht : t.Countable
    · obtain ⟨F, h1, h2⟩ := exists_support hW hd ht ((hO'o t a).preimage he.continuous) (hmem t a)
      exact ⟨F, h1.countable, fun _ ↦ h2⟩
    · exact ⟨∅, countable_empty, fun h ↦ (ht h).elim⟩
  choose Φ hΦ hΦO using hF
  have hcount := countable_st Φ fun t a _ ↦ hΦ t a
  let T : OmegaOne → Set Y := fun a ↦ {y | ∃ r : Set OmegaOne, r.Countable ∧
    (∀ b ∈ (st Φ a).2, b ∈ r ↔ b ∈ (st Φ a).1) ∧ e (chi hW r) = y}
  have hTne (a : OmegaOne) : (T a).Nonempty := ⟨_, _, (hcount a).1, fun _ _ ↦ Iff.rfl, rfl⟩
  have hTmono {a b : OmegaOne} (h : a ≤ b) : T b ⊆ T a := by
    rintro _ ⟨r, hr, h1, rfl⟩
    refine ⟨r, hr, fun d hd ↦ ?_, rfl⟩
    rw [h1 d (snd_mono Φ h hd)]
    exact ⟨fun h2 ↦ coherent Φ h h2 hd, fun h2 ↦ fst_mono Φ h h2⟩
  obtain ⟨y, hy⟩ : ∃ y, ∀ a, y ∈ closure (T a) := by
    by_contra! h
    obtain ⟨t, ht, hcov⟩ := (isLindelof_univ (X := Y)).elim_countable_subcover
      (fun a ↦ (closure (T a))ᶜ) (fun a ↦ isClosed_closure.isOpen_compl) fun y _ ↦
        mem_iUnion.mpr (h y)
    obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable ht
    obtain ⟨y, hy⟩ := hTne b
    obtain ⟨a, ha, hya⟩ := mem_iUnion₂.mp (hcov (mem_univ y))
    exact hya (subset_closure (hTmono (hb ha) hy))
  have hyO (a : OmegaOne) : y ∈ O (st Φ a).1 a := by
    refine hcl _ _ (closure_mono ?_ (hy a))
    rintro _ ⟨r, hr, h1, rfl⟩
    refine hΦO _ _ (hcount a).1 r hr fun b hb ↦ h1 b ?_
    rw [st_snd]
    exact Or.inr hb
  obtain ⟨A, hA, hAc, hyA⟩ := ho y
  have hU : (⋂ f : A, {x | ∀ z, e z = f.val → z.val x = z.val p}) ∈ 𝓝 p := by
    have := hAc.to_subtype
    refine (PSpace.isOpen_iInter _ fun f ↦ ?_).mem_nhds (mem_iInter.mpr fun f z _ ↦ rfl)
    obtain ⟨z, hz⟩ := hA f.property
    have h1 : {x | ∀ z, e z = f.val → z.val x = z.val p} = z.val ⁻¹' {z.val p} := by
      ext x
      refine ⟨fun h ↦ h z hz, fun h z' hz' ↦ ?_⟩
      rwa [he.injective (hz'.trans hz.symm)]
    rw [h1]
    exact PSpace.isOpen_fiber z.property _
  obtain ⟨a, haU, haE⟩ := hp _ hU (club_closed fun a ↦ (hcount a).2)
  obtain ⟨_, hfO, hfA⟩ := mem_closure_iff.mp hyA _ (hOo _ _) (hyO a)
  obtain ⟨z, rfl⟩ := hA hfA
  obtain ⟨h1, h2⟩ := hval _ _ z hfO
  rw [chi_of_mem hW (hcount a).1 (mem_of_closed Φ haE) (hc a)] at h1
  rw [chi_of_notMem hW fun b _ ↦ hpW b] at h2
  have h3 : z.val (c a) = z.val p := mem_iInter.mp haU ⟨_, hfA⟩ z rfl
  rw [h3] at h1
  rw [abs_lt] at h1 h2
  linarith [h1.1, h2.2]

end Main

/-- TBE-OP-3885: a Lindelöf Tychonoff P-space whose function space is `ω`-embedded in a Lindelöf
Tychonoff space is countable. -/
public theorem op3885 : QagtPartQ2.TkachukLindelofPSpaceCpOmegaEmbeddedInLindelofCountable := by
  intro X _ _ _ hP ⟨Y, _, e, _, _, he, ho⟩
  by_contra hX
  have : PSpace X := ⟨fun s hs ↦ by
    obtain ⟨u, hu, rfl⟩ := hs.eq_iInter_nat
    exact hP u hu⟩
  obtain ⟨W, hW, hne, hd⟩ := exists_family hX
  exact main hW hne hd he ho

end TopologyByExample.OpenProblems.Resolved.OmegaEmbedded
