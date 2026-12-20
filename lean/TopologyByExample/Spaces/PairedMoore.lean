/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MooreLSpace.KroneckerUniform
public import TopologyByExample.Spaces.MooreLSpace.Oscillation
public import TopologyByExample.Spaces.MooreLSpace.Space
public import TopologyByExample.Theorems.CoverGames
import all TopologyByExample.Theorems.CoverGames
import Mathlib.Logic.Equiv.Nat

/-!
# A Rothberger sum failing the ω-Lindelöf property

Moore's L-space and its variation with the oscillation count increased by one have
countable projections on countably many coordinates. Both are Rothberger. The shift
allows matched pairs to be excluded above any given ordinal by open sets in the sum.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Order
open TopologyByExample.OpenProblems.Solutions.MooreLSpace

namespace TopologyByExample.PairedMoore

open CoverGames

private theorem trace_tail {L : Ω → Ω → Finset Ω} (hL : LowerTraceAxioms L)
    {δ β : Ω} (hd : ⊥ < δ) (hb : δ ≤ β) : ∃ γ < δ, ∀ α, γ < α → α < δ →
      L α β = L α δ ∪ L δ β := by
  by_cases hl : IsSuccLimit δ
  · obtain ⟨x, hxd, hx⟩ := OmegaOne.exists_lt_forall_le_of_finite hd
      (L δ β).finite_toSet (hL.lt δ β hd)
    obtain ⟨γ, hγ, hg⟩ := hL.limit δ hl x hxd
    refine ⟨γ, hγ, fun α ha h ↦ hL.concat α δ β h.le hb ?_⟩
    exact fun y hy z hz ↦ (hx y hy).trans_lt (hg α ha h z hz)
  have hn : ¬ IsSuccPrelimit δ := fun h ↦ hl ⟨not_isMin_of_lt hd, h⟩
  rw [isSuccPrelimit_iff_forall_lt_nonempty_Ioo] at hn
  obtain ⟨γ, hγ⟩ := not_forall.mp hn
  obtain ⟨hg, h⟩ := not_imp.mp hγ
  exact ⟨γ, hg, fun α ha hb ↦ (h ⟨α, ha, hb⟩).elim⟩

/-- Read a column of a colouring through a given ordinal and pad it with zeroes. -/
def initial (c : Ω → Ω → ℕ) (δ β α : Ω) : ℕ := if α ≤ δ then c α β else 0

/-- The oscillation counts on each countable initial segment have countable range. -/
theorem countable_oscillations {e : Ω → Ω → ℕ} {L : Ω → Ω → Finset Ω}
    (he : CoherentFTO e) (hL : LowerTraceAxioms L) (δ : Ω) :
    (range (initial (osc e L) δ)).Countable := by
  let c := osc e L
  induction δ using WellFoundedLT.induction with
  | ind δ ih =>
    rcases (show ⊥ ≤ δ from bot_le).eq_or_lt with rfl | hd
    · refine (countable_range (fun m : ℕ ↦ fun α : Ω ↦ if α ≤ ⊥ then m else 0)).mono ?_
      rintro _ ⟨β, rfl⟩
      refine ⟨c ⊥ β, funext fun α ↦ ?_⟩
      by_cases ha : α ≤ ⊥
      · rw [le_antisymm ha bot_le]
        rfl
      simp only [initial, ite_eq_right ha]
    let data := {s : Finset Ω | ∀ x ∈ s, x < δ} ×ˢ range (restr e δ) ×ˢ (univ : Set ℕ)
    have hc : data.Countable := (countable_finset_lt δ).prod
      ((countable_range_restr he δ).prod countable_univ)
    let build (γ : Ω) (p : (Ω → ℕ) × Finset Ω × (Ω → ℕ) × ℕ) (α : Ω) :=
      if α ≤ γ then p.1 α
      else if α < δ then oscList (e α) p.2.2.1 ((L α δ ∪ p.2.1).sort (· ≤ ·))
      else if α = δ then p.2.2.2 else 0
    have hcount := (OmegaOne.countable_Iio δ).biUnion fun γ hg ↦
      ((ih γ hg).prod hc).image (build γ)
    refine (((OmegaOne.countable_Iio δ).image (initial c δ)).union hcount).mono ?_
    rintro _ ⟨β, rfl⟩
    rcases lt_or_ge β δ with hb | hb
    · exact Or.inl ⟨β, hb, rfl⟩
    obtain ⟨γ, hγ, htrace⟩ := trace_tail hL hd hb
    refine Or.inr (mem_biUnion (x := γ) hγ
      ⟨(initial c γ β, L δ β, restr e δ β, c δ β),
        ⟨mem_range_self _, hL.lt δ β hd, mem_range_self _, trivial⟩, ?_⟩)
    funext α
    by_cases ha : α ≤ γ
    · simp only [build, ha, ↓reduceIte, initial, ha.trans hγ.le, c]
    rcases lt_trichotomy α δ with h | rfl | h
    · simp only [build, ite_eq_right ha, ite_eq_left h, initial, ite_eq_left h.le]
      rw [← htrace α (not_le.mp ha) h]
      refine oscList_congr (fun _ _ ↦ rfl) fun x hx ↦ ?_
      have hxa := hL.lt α β (bot_le.trans_lt (not_le.mp ha)) x
        ((Finset.mem_sort _).mp hx)
      exact ite_eq_left (hxa.trans h)
    · simp only [build, ite_eq_right ha, lt_self_iff_false, ite_false, ite_true,
        initial, le_refl, c]
    simp only [build, ite_eq_right ha, ite_eq_right h.not_gt, ite_eq_right h.ne',
      initial, ite_eq_right h.not_ge]

/-- A fixed integer-linearly independent family of circle elements. -/
def z : Ω → UnitAddCircle := exists_linearIndependent_omegaOne.choose

/-- Moore's colouring, with an additional step on the second summand. -/
def colour (b : Bool) (α β : Ω) := osc OmegaOne.coherentSeq lowerTrace α β + b.toNat

/-- The two summands with their induced topologies. -/
abbrev Copy (b : Bool) := MooreSpace z (colour b)

/-- The topological sum. -/
abbrev Space := Σ b : Bool, Copy b

/-- Each ordinal indexes a point on either side. -/
def atIndex (b : Bool) (β : Ω) : Space := ⟨b, ⟨β⟩⟩

/-- There is a point on the first side. -/
theorem nonempty : Nonempty Space := ⟨atIndex false ⊥⟩

/-- The space has a pair of points indexed by zero. -/
theorem nontrivial : Nontrivial Space := by
  refine ⟨atIndex false ⊥, atIndex true ⊥, fun h ↦ ?_⟩
  exact Bool.false_ne_true (congrArg Sigma.fst h)

/-- The extra step preserves the oscillation hypothesis. -/
theorem shifted (b : Bool) : OscHypothesis (colour b) := by
  intro k A B ha hb n
  obtain ⟨a, hA, r, hB, hlt, h⟩ := oscHypothesis_of _ _ coherentFTO_coherentSeq
    lowerTraceAxioms k A B ha hb n
  refine ⟨a, hA, r, hB, hlt, fun i m ↦ ?_⟩
  rw [colour, colour, h i m, Nat.add_right_comm]

/-- Both summands satisfy Moore's hereditary Lindelöf criterion. -/
theorem hereditarily_lindelof (b : Bool) : HereditarilyLindelofSpace (Copy b) :=
  hereditarilyLindelofSpace z (colour b) exists_linearIndependent_omegaOne.choose_spec
    (shifted b) uniformKronecker

private theorem representatives (b : Bool) (δ : Ω) :
    ∃ r : ℕ → Copy b, ∀ y : Copy b, ∃ n, ∀ α ≤ δ,
      embed z (colour b) (r n) α = embed z (colour b) y α := by
  let f (x : Copy b) (α : Iic δ) := embed z (colour b) x α.val
  let g (s : Ω → ℕ) (α : Iic δ) := (s α.val + b.toNat + 1) • z α.val
  have hc : (range f).Countable := by
    have hi := countable_oscillations coherentFTO_coherentSeq lowerTraceAxioms δ
    refine (((OmegaOne.countable_Iic δ).image (fun β ↦ f ⟨β⟩)).union (hi.image g)).mono ?_
    rintro _ ⟨⟨β⟩, rfl⟩
    rcases le_or_gt β δ with h | h
    · exact Or.inl ⟨β, h, rfl⟩
    refine Or.inr ⟨_, mem_range_self β, funext fun α ↦ ?_⟩
    have ha : α.val ≤ δ := α.property
    simp only [f, g, embed, point, initial, ite_eq_left ha, ite_eq_left (ha.trans_lt h), colour]
  have hn : (range f).Nonempty := ⟨_, mem_range_self ⟨⊥⟩⟩
  obtain ⟨v, hv⟩ := hc.exists_eq_range hn
  have hv' : ∀ n, ∃ x, f x = v n := by
    intro n
    have h : v n ∈ range f := hv.symm ▸ mem_range_self n
    exact h
  choose r hr using hv'
  refine ⟨r, fun y ↦ ?_⟩
  obtain ⟨n, hn⟩ := (show f y ∈ range v from hv ▸ mem_range_self y)
  exact ⟨n, fun α hα ↦ congrFun ((hr n).trans hn) ⟨α, hα⟩⟩

private theorem refine_open (b : Bool) (U : Set (Set Space)) (hu : Legal .point U)
    (x : Copy b) : ∃ (V : Set Space) (W : Set (Copy b)) (a : Ω),
      V ∈ U ∧ IsOpen W ∧ x ∈ W ∧ ∀ y ∈ W, ∀ w : Copy b,
        (∀ α ≤ a, embed z (colour b) w α = embed z (colour b) y α) → ⟨b, w⟩ ∈ V := by
  obtain ⟨V, hV, hx⟩ := hu.2.2.2 {⟨b, x⟩} ⟨_, rfl⟩
  have ho := (isOpen_sigma_iff.mp (hu.2.1 V hV)) b
  obtain ⟨T, ht, he⟩ := isOpen_induced_iff.mp ho
  have hx' : embed z (colour b) x ∈ T := by
    change x ∈ embed z (colour b) ⁻¹' T
    rw [he]
    exact hx (mem_singleton _)
  obtain ⟨F, B, hB, hsub⟩ := exists_basic_nhds ht hx'
  obtain ⟨a, ha⟩ := F.finite_toSet.bddAbove
  let W := embed z (colour b) ⁻¹' (Set.pi (F : Set Ω) B)
  have hw : IsOpen W := (isOpen_set_pi F.finite_toSet fun α hα ↦
    isOpen_of_mem_countableBasis (hB α hα).1).preimage (isInducing_embed _ _).continuous
  refine ⟨V, W, a, hV, hw, fun α hα ↦ (hB α hα).2, fun y hy w h ↦ ?_⟩
  change w ∈ Sigma.mk b ⁻¹' V
  rw [← he]
  exact hsub fun α hα ↦ (h α (ha hα)).symm ▸ hy α hα

private theorem select_copy (b : Bool) (U : ℕ → Set (Set Space))
    (hu : ∀ n, Legal .point (U n)) :
    ∃ f : ℕ → Set Space, (∀ n, f n ∈ U n) ∧ ∀ y : Copy b, ∃ n, ⟨b, y⟩ ∈ f n := by
  have := hereditarily_lindelof b
  have : Nonempty (Copy b) := ⟨⟨⊥⟩⟩
  choose V W a hv hw hx hsub using fun n ↦ refine_open b (U n) (hu n)
  choose p hp using fun n ↦ isLindelof_univ.indexed_countable_subcover (W n) (hw n)
    (fun x _ ↦ mem_iUnion.mpr ⟨x, hx n x⟩)
  obtain ⟨δ, hd⟩ := OmegaOne.bddAbove_of_countable
    (countable_iUnion fun n ↦ countable_range fun i ↦ a n (p n i))
  obtain ⟨r, hr⟩ := representatives b δ
  choose j hj using fun n ↦ mem_iUnion.mp (hp n (mem_univ (r n)))
  refine ⟨fun n ↦ V n (p n (j n)), fun n ↦ hv _ _, fun y ↦ ?_⟩
  obtain ⟨n, hn⟩ := hr y
  have hle : a n (p n (j n)) ≤ δ := hd (mem_iUnion.mpr ⟨n, mem_range_self (j n)⟩)
  exact ⟨n, hsub _ _ _ (hj n) y fun α hα ↦ (hn α (hα.trans hle)).symm⟩

private theorem select (U : ℕ → Set (Set Space)) (hu : ∀ n, Legal .point (U n)) :
    ∃ f : ℕ → Set Space, (∀ n, f n ∈ U n) ∧ ∀ y, ∃ n, y ∈ f n := by
  let e := Equiv.boolProdNatEquivNat
  choose f hf hc using fun b ↦ select_copy b (fun n ↦ U (e (b, n))) fun _ ↦ hu _
  refine ⟨fun n ↦ f (e.symm n).1 (e.symm n).2, fun n ↦ ?_, ?_⟩
  · simpa only [Prod.mk.eta, Equiv.apply_symm_apply] using hf (e.symm n).1 (e.symm n).2
  rintro ⟨b, y⟩
  obtain ⟨n, hn⟩ := hc b y
  exact ⟨e (b, n), by simpa only [Equiv.symm_apply_apply] using hn⟩

/-- The sum of the two Moore spaces is Rothberger. -/
theorem rothberger : Wins .point .one .sequence Space := by
  classical
  choose! F hf hc using select
  refine ⟨fun U j ↦ {F U j}, fun U V _ he ↦ ?_, fun U hu ↦ ?_⟩
  · rw [show U = V from funext fun i ↦ he i trivial]
  refine ⟨fun j ↦ ⟨singleton_subset_iff.mpr (hf U hu j), _, rfl⟩, ?_⟩
  rintro _ ⟨x, rfl⟩
  obtain ⟨j, hj⟩ := hc U hu x
  exact ⟨_, mem_iUnion.mpr ⟨j, rfl⟩, singleton_subset_iff.mpr hj⟩

private def matched (U : Set Space) : Set Ω :=
  {β | atIndex false β ∈ U ∧ atIndex true β ∈ U}

private theorem avoid_pairs (α : Ω) : ∃ U : Set Space, IsOpen U ∧
    (∀ x : Space, x.snd.toΩ ≤ α → x ∈ U) ∧ matched U ⊆ Iic α := by
  have hz : z α ≠ 0 := by
    simpa only [one_smul] using
      nsmul_ne_zero_of_linearIndependent (z := z)
        exists_linearIndependent_omegaOne.choose_spec α (Nat.one_ne_zero)
  obtain ⟨V, W, hv, hw, hzv, hzw, hd⟩ := t2_separation hz
  let U : Set Space := {x | if x.fst then embed z (colour x.fst) x.snd α ∈ W
    else embed z (colour x.fst) x.snd α + z α ∈ V}
  have hc (b : Bool) : Continuous (fun x : Copy b ↦ embed z (colour b) x α) :=
    (continuous_apply α).comp (isInducing_embed _ _).continuous
  refine ⟨U, isOpen_sigma_iff.mpr ?_, ?_, ?_⟩
  · rintro (_ | _)
    · exact hv.preimage ((hc false).add continuous_const)
    exact hw.preimage (hc true)
  · rintro ⟨b, ⟨β⟩⟩ (h : β ≤ α)
    cases b
    · change point z (colour false) β α + z α ∈ V
      simpa only [point, ite_eq_right h.not_gt, zero_add] using hzv
    change point z (colour true) β α ∈ W
    simpa only [point, ite_eq_right h.not_gt] using hzw
  · rintro β ⟨h₁, h₂⟩
    change point z (colour false) β α + z α ∈ V at h₁
    change point z (colour true) β α ∈ W at h₂
    change β ≤ α
    apply le_of_not_gt
    intro h
    have he : point z (colour true) β α = point z (colour false) β α + z α := by
      simp only [point, ite_eq_left h, colour, Bool.toNat_true, Bool.toNat_false, Nat.add_zero]
      rw [succ_nsmul]
    rw [he] at h₂
    exact disjoint_left.mp hd h₁ h₂

/-- No countable subfamily of the cover by open sets with bounded matching pairs
covers all two-point subsets. -/
theorem not_omegaLindelof : ¬CountableSubcover .omega Space := by
  intro h
  let U := {u : Set Space | IsOpen u ∧ (matched u).Countable}
  have exists_member (s : Set Space) (hs : s.Finite) : ∃ u ∈ U, s ⊆ u := by
    obtain ⟨a, ha⟩ := (hs.image (fun x ↦ x.snd.toΩ)).bddAbove
    obtain ⟨u, hu, hc, hm⟩ := avoid_pairs a
    exact ⟨u, ⟨hu, (OmegaOne.countable_Iic a).mono hm⟩, fun x hx ↦
      hc x (ha (mem_image_of_mem _ hx))⟩
  have bad : ¬(univ : Set Ω).Countable := fun hc ↦ not_countable (countable_univ_iff.mp hc)
  have legal : Legal .omega U := by
    obtain ⟨u, hu, -⟩ := exists_member _ finite_empty
    refine ⟨⟨u, hu⟩, fun _ hv ↦ hv.1, fun _ hv ↦ bad (hv.2.mono ?_), exists_member⟩
    exact fun _ _ ↦ ⟨mem_univ _, mem_univ _⟩
  obtain ⟨V, hv, hc, hh⟩ := h.out U legal
  apply bad
  apply (hc.biUnion fun u hm ↦ (hv hm).2).mono
  intro β _
  obtain ⟨v, hm, he⟩ := hh {atIndex false β, atIndex true β} ((finite_singleton _).insert _)
  exact mem_iUnion₂.mpr ⟨v, hm, he (mem_insert _ _), he (Or.inr (mem_singleton _))⟩

end TopologyByExample.PairedMoore
