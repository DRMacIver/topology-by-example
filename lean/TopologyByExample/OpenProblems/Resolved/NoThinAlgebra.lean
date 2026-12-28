/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.BadMatrix
public import TopologyByExample.OpenProblems.Resolved.ThinTreePFA
public import TopologyByExample.OpenProblems.PorterWoodsMonkSetTheory
import TopologyByExample.Axioms.PseudoIntersectionAlephOne

/-!
# Countably distributive algebras under the Proper Forcing Axiom

Under the Proper Forcing Axiom there is no atomless complete Boolean algebra whose antichains have
at most `ℵ₁` members and which satisfies the distributive law for countably many covers with `ℵ₁`
members.

Consider a family of covers of least length that cannot be decided below some element, and the tree
of the decisions of its initial segments. Under the axiom there is an `ω₁`-sequence of levels of
this tree that is covered by countably many antichains and disjoint tails of cofinal branches. By
the distributive law some nonzero element `a` avoids the antichains from some level on, so below `a`
all decisions on later levels of the sequence belong to one tail. If the sequence of levels is
cofinal, then `a` decides all covers, which is impossible. Otherwise no sequence of length `ω₁` is
cofinal, and the differences of the successive values along the branch are more than `ℵ₁` disjoint
elements.

The two theorems on trees behind this argument are due to J. E. Baumgartner.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Cardinal

namespace TopologyByExample.OpenProblems.Resolved.ThinTrees

open SetTheory BadMatrix

variable {B I W : Type} [CompleteBooleanAlgebra B] [LinearOrder I] [LinearOrder W]
  {M : BadMatrix W I B} {ψ : I → W}

/-- A nonzero element can be chosen so that it meets no node of the antichains from some level
on. -/
theorem exists_avoid_colours (hN : Distributive I B ℕ) (hI : CountablyBounded I)
    (C : Covering I (Node.level : M.Node → W) ψ) : ∃ a, a ≠ ⊥ ∧ a ≤ M.base ∧ ∃ i, ∀ n,
      ∀ p ∈ C.colour n, ∀ u ∈ C.levels, i ≤ u.1 → u.2 = p.level → a ⊓ p.val = ⊥ := by
  let Y (n : ℕ) (i : I) : Set M.Node := {p ∈ C.colour n | ∃ u ∈ C.levels, i ≤ u.1 ∧ u.2 = p.level}
  let y (n : ℕ) (i : I) : B := ⨆ p : Y n i, p.val.val
  have h1 (n : ℕ) : ⨅ i, y n i = ⊥ := by
    by_contra hz
    obtain ⟨i₁, -⟩ := hI ∅ countable_empty
    obtain ⟨⟨p, hp, u, hu, _, hup⟩, h1⟩ := exists_inf_ne_bot hz (iInf_le _ i₁)
    obtain ⟨i₂, hi₂⟩ := hI {u.1} (countable_singleton _)
    obtain ⟨⟨p', hp', u', hu', hi, hup'⟩, h2⟩ :=
      exists_inf_ne_bot h1 (inf_le_left.trans (iInf_le _ i₂))
    have hlt : u.1 < u'.1 := (hi₂ _ rfl).trans_le hi
    have hl : p.level < p'.level := by
      rcases C.chain u hu u' hu' with h | h | h
      · exact (hlt.ne (congrArg Prod.fst h)).elim
      · exact hup ▸ hup' ▸ h.2
      · exact (hlt.not_gt h.1).elim
    have hle : p ≤ p' := Node.le_of_inf_ne_bot hl.le
      (ne_bot_of_le_ne_bot h2 (inf_le_inf inf_le_right le_rfl))
    exact C.not_lt n p hp p' hp' (hle.lt_of_ne fun h ↦ hl.ne (congrArg Node.level h))
  obtain ⟨a, ha, hab, h⟩ := hN (fun n i ↦ (y n i)ᶜ)
    (fun n ↦ by rw [← compl_iInf, h1, compl_bot]) M.base M.base_ne
  choose f hf using h
  obtain ⟨i, hi⟩ := hI (range f) (countable_range f)
  refine ⟨a, ha, hab, i, fun n p hp u hu hiu hup ↦ ?_⟩
  have h2 : p.val ≤ y n (f n) := le_iSup_of_le
    (⟨p, hp, u, hu, (hi _ (mem_range_self n)).le.trans hiu, hup⟩ : Y n (f n)) le_rfl
  exact disjoint_iff.1 ((le_compl_iff_disjoint_right.1 (hf n)).mono_right h2)

/-- Some nonzero element is below all sufficiently late values of one of the branches. -/
theorem exists_below_tail [Nonempty I] (hB : SmallAntichains B) (hN : Distributive I B ℕ)
    (hI : CountablyBounded I) (C : Covering I (Node.level : M.Node → W) ψ) :
    ∃ r ∈ C.tails, ∃ a, a ≠ ⊥ ∧ a ≤ M.base ∧
      ∃ i, ∀ u ∈ C.levels, i ≤ u.1 → a ≤ (r.1 u.2).val := by
  have hT := isThinTree (M := M) hB
  obtain ⟨a, ha, hab, i, hi⟩ := exists_avoid_colours hN hI C
  obtain ⟨v, hv, hiv, -⟩ := C.exists_level i
  have hle {u} (hu : u ∈ C.levels) (h : v.1 ≤ u.1) : v.2 ≤ u.2 := by
    rcases C.chain v hv u hu with h1 | h1 | h1
    exacts [h1 ▸ le_rfl, h1.2.le, (h.not_gt h1.1).elim]
  have h4 (u) (hu : u ∈ C.levels) (hvu : v.1 ≤ u.1) (p : M.Node) (hp : p.level = u.2)
      (hap : a ⊓ p.val ≠ ⊥) : ∃ r ∈ C.tails, r.2 < v.2 ∧ r.1 u.2 = p := by
    rcases C.cover u hu p hp with ⟨n, hn⟩ | ⟨r, hr, hru, hrp⟩
    · exact (hap (hi n p hn u hu (hiv.trans hvu) hp.symm)).elim
    refine ⟨r, hr, ?_, hrp⟩
    by_contra hrv
    push Not at hrv
    obtain ⟨u', hu', hur⟩ := C.mem r hr
    have hvu' : v.1 ≤ u'.1 := by
      rcases C.chain v hv u' hu' with h1 | h1 | h1
      exacts [h1 ▸ le_rfl, h1.1.le, ((hur ▸ hrv).not_gt h1.2).elim]
    have hrb := C.branch r hr
    rcases C.cover u' hu' (r.1 r.2) ((hrb.ht_eq _).trans hur.symm) with ⟨n, hn⟩ | ⟨s, hs, hsu, hsr⟩
    · refine hap (bot_unique ?_)
      rw [← hi n _ hn u' hu' (hiv.trans hvu') (hur.trans (hrb.ht_eq _).symm), ← hrp]
      exact inf_le_inf le_rfl (hrb.mono hru.le).2
    · rw [hur] at hsu hsr
      have := C.split r hr s hs fun h ↦ hsu.ne (congrArg Prod.snd h.symm)
      rw [max_eq_left hsu.le] at this
      exact this hsr.symm
  obtain ⟨p, hpv, hap⟩ := M.exists_node ha hab v.2
  obtain ⟨r, hr, hrv, hrp⟩ := h4 v hv le_rfl p hpv hap
  refine ⟨r, hr, a ⊓ p.val, hap, inf_le_left.trans hab, v.1, fun u hu hvu ↦ ?_⟩
  by_contra hcon
  have h5 : a ⊓ p.val ⊓ (r.1 u.2).valᶜ ≠ ⊥ := fun h ↦
    hcon (by simpa using le_compl_iff_disjoint_right.2 (disjoint_iff.2 h))
  obtain ⟨q, hq, hqa⟩ := M.exists_node h5 (inf_le_left.trans (inf_le_left.trans hab)) u.2
  obtain ⟨s, hs, hsv, hsq⟩ := h4 u hu hvu q hq
    (ne_bot_of_le_ne_bot hqa (inf_le_inf (inf_le_left.trans inf_le_left) le_rfl))
  have hrb := C.branch r hr
  have hsb := C.branch s hs
  have h6 : p.val ⊓ (s.1 v.2).val ≠ ⊥ := ne_bot_of_le_ne_bot hqa
    (inf_le_inf (inf_le_left.trans inf_le_right) (hsq ▸ (hsb.mono (hle hu hvu)).2))
  have h7 : p.level = (s.1 v.2).level := hpv.trans (hsb.ht_eq _).symm
  have h8 : r.1 v.2 = s.1 v.2 := hrp.trans ((Node.le_of_inf_ne_bot h7.le h6).antisymm
    (Node.le_of_inf_ne_bot h7.ge (inf_comm p.val _ ▸ h6)))
  have hrs : r = s := by
    by_contra hrs
    have hm : max r.2 s.2 ≤ v.2 := max_le hrv.le hsv.le
    exact C.split r hr s hs hrs (hT.eq_of_ht_eq (hrb.mono hm) (h8 ▸ hsb.mono hm)
      ((hrb.ht_eq _).trans (hsb.ht_eq _).symm))
  refine hqa (bot_unique ((inf_le_inf inf_le_right le_rfl).trans ?_))
  rw [hrs, hsq, compl_inf_self]

/-- The chosen levels cannot be cofinal. -/
theorem not_cofinal [Nonempty I] (hB : SmallAntichains B) (hN : Distributive I B ℕ)
    (hI : CountablyBounded I) (C : Covering I (Node.level : M.Node → W) ψ) :
    ¬ ∀ x, ∃ i, x ≤ ψ i := by
  intro hψ
  obtain ⟨r, hr, a, ha, hab, i₀, h⟩ := exists_below_tail hB hN hI C
  obtain ⟨x, hx⟩ := M.bad a ha hab
  obtain ⟨x', hx'⟩ := M.bounded {x} (countable_singleton _)
  obtain ⟨i, hi⟩ := hψ x'
  obtain ⟨u, hu, -, hu2⟩ := C.exists_level i
  obtain ⟨v, hv, hv1, -⟩ := C.exists_level i₀
  have hxu : x < u.2 := (hx' x rfl).trans_le (hi.trans hu2)
  obtain ⟨w, hw, hw1, hw2⟩ : ∃ w ∈ C.levels, i₀ ≤ w.1 ∧ x < w.2 := by
    rcases C.chain u hu v hv with h1 | h1 | h1
    exacts [⟨u, hu, h1 ▸ hv1, hxu⟩, ⟨v, hv, hv1, hxu.trans h1.2⟩, ⟨u, hu, hv1.trans h1.1.le, hxu⟩]
  obtain ⟨s, hs⟩ := (r.1 w.2).exists_eq
  have h1 := h w hw hw1
  rw [hs, (C.branch r hr).ht_eq] at h1
  exact hx (s x) (h1.trans (M.cell_le hw2 s))

omit [LinearOrder I] in
/-- If the tree has a cofinal branch, then some family of `ℵ₁` levels is cofinal. -/
theorem exists_cofinal [WellFoundedLT W] (hB : SmallAntichains B) (hI : #I = ℵ₁) {β : W → M.Node}
    (hβ : IsBranch (Node.level : M.Node → W) β) : ∃ ψ : I → W, ∀ x, ∃ i, x ≤ ψ i := by
  classical
  have hanti {x y : W} (h : x ≤ y) : (β y).val ≤ (β x).val := (hβ.mono h).2
  have hlt (x : W) : ∃ y, (β y).val < (β x).val := by
    by_contra hc
    push Not at hc
    have hle (y : W) : (β x).val ≤ (β y).val := by
      rcases le_total x y with h | h
      · exact ((hanti h).eq_of_not_lt (hc y)).ge
      · exact hanti h
    obtain ⟨y, hy⟩ := M.bad _ (β x).ne_bot (β x).val_le_base
    obtain ⟨z, hz⟩ := M.bounded {y} (countable_singleton _)
    obtain ⟨s, hs⟩ := (β z).exists_eq
    rw [hβ.ht_eq] at hs
    exact hy (s y) ((hle z).trans (hs ▸ M.cell_le (hz y rfl) s))
  let nxt (x : W) : W := wellFounded_lt.min {y | (β y).val < (β x).val} (hlt x)
  have hnxt (x : W) : (β (nxt x)).val < (β x).val :=
    wellFounded_lt.min_mem {y | (β y).val < (β x).val} (hlt x)
  have hnxt' {x y : W} (h : (β y).val < (β x).val) : nxt x ≤ y :=
    not_lt.1 (wellFounded_lt.not_lt_min {y | (β y).val < (β x).val} h)
  let X : Set W := {x | ∀ y < x, (β x).val < (β y).val}
  let d (x : W) : B := (β x).val \ (β (nxt x)).val
  have hd (x : W) : d x ≠ ⊥ := fun h ↦ (hnxt x).not_ge (sdiff_eq_bot_iff.1 h)
  have hdd {x y : W} (hy : y ∈ X) (hxy : x < y) : d x ⊓ d y = ⊥ :=
    disjoint_iff.1 (disjoint_sdiff_self_left.mono_right
      (sdiff_le.trans (hanti (hnxt' (hy x hxy)))))
  have hdis {x y : W} (hx : x ∈ X) (hy : y ∈ X) (hxy : x ≠ y) : d x ⊓ d y = ⊥ := by
    rcases hxy.lt_or_gt with h | h
    · exact hdd hy h
    · rw [inf_comm]
      exact hdd hx h
  have hinj : InjOn d X := by
    intro x hx y hy hxy
    by_contra hne
    exact hd x (by simpa [← hxy] using hdis hx hy hne)
  have hX : #X ≤ #I := by
    rw [hI, ← mk_image_eq_of_injOn _ _ hinj]
    refine hB _ ?_ ?_
    · rintro _ ⟨x, -, rfl⟩
      exact hd x
    · rintro _ ⟨x, hx, rfl⟩ _ ⟨y, hy, rfl⟩ hne
      exact hdis hx hy fun h ↦ hne (congrArg d h)
  obtain ⟨e⟩ := hX
  obtain ⟨x₀, -⟩ := M.bounded ∅ countable_empty
  refine ⟨Function.extend e Subtype.val fun _ ↦ x₀, fun z ↦ ?_⟩
  obtain ⟨y, hy⟩ := hlt z
  let x := wellFounded_lt.min {x | (β x).val ≤ (β y).val} ⟨y, le_rfl⟩
  have hxy : (β x).val ≤ (β y).val :=
    wellFounded_lt.min_mem {x | (β x).val ≤ (β y).val} ⟨y, le_rfl⟩
  have hxX : x ∈ X := fun y' hy' ↦ (hanti hy'.le).lt_of_ne fun h ↦
    wellFounded_lt.not_lt_min {x | (β x).val ≤ (β y).val} (h ▸ hxy : (β y').val ≤ _) hy'
  refine ⟨e ⟨x, hxX⟩, ?_⟩
  rw [e.injective.extend_apply]
  by_contra hcon
  exact ((hxy.trans_lt hy).trans_le (hanti (not_le.1 hcon).le)).false

/-- Under the Proper Forcing Axiom, a countably distributive complete Boolean algebra whose
antichains have at most `ℵ₁` members has an atom. -/
theorem exists_atom (h : PFA) (hB : SmallAntichains B) (hI : CountablyBounded I) (hIc : #I = ℵ₁)
    (hN : Distributive I B ℕ) (h01 : (⊥ : B) ≠ ⊤) :
    ∃ b : B, b ≠ ⊥ ∧ ∀ a, a ≠ ⊥ → ¬ a < b := by
  by_contra hat
  push Not at hat
  have hc : ℵ₁ < (𝔠 : Cardinal.{0}) :=
    (CardinalCharacteristics.aleph_one_lt_pseudoIntersectionNumber_of_maAlephOne
      (martinsAxiomKappa_alephOne_of_pfa h)).trans_le
        CardinalCharacteristics.pseudoIntersectionNumber_le_continuum
  obtain ⟨W, _, _, ⟨M⟩⟩ := exists_badMatrix hB hIc hN hat h01
  have : Nonempty I := by
    rw [← mk_ne_zero_iff, hIc]
    exact (aleph_pos 1).ne'
  obtain ⟨x₀, -⟩ := M.bounded ∅ countable_empty
  have : Nonempty M.Node := ⟨(M.exists_node M.base_ne le_rfl x₀).choose⟩
  have key (ψ : I → W) : Nonempty (Covering I (Node.level : M.Node → W) ψ) :=
    nonempty_covering hc h (isThinTree hB) hI hIc ψ
  obtain ⟨C⟩ := key fun _ ↦ x₀
  obtain ⟨r, hr, -⟩ := exists_below_tail hB hN hI C
  obtain ⟨ψ, hψ⟩ := exists_cofinal hB hIc (C.branch r hr)
  obtain ⟨C'⟩ := key ψ
  exact not_cofinal hB hN hI C' hψ

/-- **TBE-OP-1250.** Under the Proper Forcing Axiom there is no atomless complete Boolean algebra
with more than `ℵ₁` elements whose antichains have at most `ℵ₁` members and which satisfies the
countable distributive law and the bounding property for families of `ℵ₁` covers. -/
theorem op1250 (h : PFA) :
    ¬ PorterWoodsMonkSetTheory.OmegaOneRandomLikeForcingAlgebraExists := by
  rintro ⟨B, _, I, _, _, ⟨h01, hdis, hcompl⟩, hIc, hIi, -, hat, hcc, hd, -⟩
  choose c hc1 hc2 using hcompl
  let _ : CompleteBooleanAlgebra B :=
    { ‹CompleteLattice B› with
      le_sup_inf := (DistribLattice.ofInfSupLe fun a b c ↦ (hdis a b c).le).le_sup_inf
      compl := c
      inf_compl_le_bot := fun x ↦ (hc1 x).le
      top_le_sup_compl := fun x ↦ (hc2 x).ge }
  have hB : SmallAntichains B := by
    intro A h0 h1
    have h2 : aleph 2 = Order.succ (ℵ₁ : Cardinal.{0}) := by
      rw [succ_aleph, one_add_one_eq_two]
    exact Order.lt_succ_iff.1 (h2 ▸ hcc A h0 h1)
  have hI : CountablyBounded I := by
    intro S hS
    by_contra hcon
    push Not at hcon
    have h1 : (Set.univ : Set I) = ⋃ s ∈ S, Iic s :=
      (eq_univ_of_forall fun i ↦ by simpa using hcon i).symm
    have h2 : (Set.univ : Set I).Countable := by
      rw [h1]
      refine hS.biUnion fun s _ ↦ ?_
      rw [← insert_Iio]
      exact (le_aleph0_iff_set_countable.1 (hIi s)).insert s
    have h3 := h2.le_aleph0
    rw [mk_univ, hIc] at h3
    exact h3.not_gt aleph0_lt_aleph_one
  obtain ⟨b, hb, hb'⟩ := exists_atom h hB hI hIc (distributive_nat hd) h01
  obtain ⟨a, ha, hab⟩ := hat b hb
  exact hb' a ha hab

end TopologyByExample.OpenProblems.Resolved.ThinTrees
