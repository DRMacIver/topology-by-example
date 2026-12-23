/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Layer012
import all TopologyByExample.Forcing.Layer012
import all TopologyByExample.Forcing.Constructible.Axioms
import TopologyByExample.Forcing.CohenSymmetry.Finite
import TopologyByExample.Forcing.Examples.NSVGammaNDefs
import TopologyByExample.Forcing.Internal.DependentChoice
import TopologyByExample.Forcing.Internal.HTheta
import TopologyByExample.Forcing.Internal.PairSelector
import TopologyByExample.Forcing.PPoint.LimitRelations

/-!
# A coherent Souslin tree from diamond

By recursion on countable ordinals choose binary sequences, each almost
extending all the earlier ones. At a limit level the sequence is chosen so
that all its finite modifications extend members of the antichain guessed by
the diamond sequence. The finite modifications of the chosen sequences then
form a normal Souslin tree. A sequence whose values are taken from two nodes
of one level is again a node, so this tree is closed under merging.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.SouslinPair

open TransitiveModel

/-- A function into the two element set, with prescribed domain. -/
@[expose] def Bin (α x : ZFSet.{u}) : Prop := ZFSet.IsFunc α (zfNat.{u} 2) x

variable {α β γ x y u v w z b c ξ : ZFSet.{u}}

/-- Members of a binary sequence are pairs of an index and a digit. -/
theorem Bin.cases (hx : Bin α x) (hz : z ∈ x) :
    ∃ ξ ∈ α, ∃ b ∈ zfNat.{u} 2, z = ZFSet.pair ξ b := by
  obtain ⟨ξ, hξ, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hx.1 hz)
  exact ⟨ξ, hξ, b, hb, rfl⟩

/-- The index of a pair in a binary sequence. -/
theorem Bin.idx (hx : Bin α x) (hz : ZFSet.pair ξ b ∈ x) : ξ ∈ α :=
  (ZFSet.pair_mem_prod.mp (hx.1 hz)).1

/-- The digit of a pair in a binary sequence. -/
theorem Bin.digit (hx : Bin α x) (hz : ZFSet.pair ξ b ∈ x) : b ∈ zfNat.{u} 2 :=
  (ZFSet.pair_mem_prod.mp (hx.1 hz)).2

/-- A binary sequence takes a value at each index. -/
theorem Bin.total (hx : Bin α x) (hξ : ξ ∈ α) : ∃ b, ZFSet.pair ξ b ∈ x :=
  (hx.2 ξ hξ).imp fun _ h ↦ h.1

/-- Values of a binary sequence are unique. -/
theorem Bin.uniq (hx : Bin α x) (hb : ZFSet.pair ξ b ∈ x) (hc : ZFSet.pair ξ c ∈ x) : b = c :=
  (isFunction_of_isFunc hx).2 ξ b c hb hc

/-- Constructor for binary sequences. -/
theorem Bin.mk (hs : ∀ z ∈ x, ∃ ξ ∈ α, ∃ b ∈ zfNat.{u} 2, z = ZFSet.pair ξ b)
    (ht : ∀ ξ ∈ α, ∃ b, ZFSet.pair ξ b ∈ x)
    (hu : ∀ ξ b c, ZFSet.pair ξ b ∈ x → ZFSet.pair ξ c ∈ x → b = c) : Bin α x := by
  refine ⟨fun z hz ↦ ?_, fun ξ hξ ↦ ?_⟩
  · obtain ⟨ξ, hξ, b, hb, rfl⟩ := hs z hz
    exact ZFSet.pair_mem_prod.mpr ⟨hξ, hb⟩
  obtain ⟨b, hb⟩ := ht ξ hξ
  exact ⟨b, hb, fun c hc ↦ hu ξ c b hc hb⟩

/-- Inclusion of binary sequences gives inclusion of their domains. -/
theorem Bin.dom_subset (hx : Bin α x) (hy : Bin β y) (h : x ⊆ y) : α ⊆ β := by
  intro ξ hξ
  obtain ⟨b, hb⟩ := hx.total hξ
  exact hy.idx (h hb)

/-- A binary sequence agrees with every larger one at its indices. -/
theorem Bin.mem_of_subset (hx : Bin α x) (hy : Bin β y) (h : x ⊆ y) (hξ : ξ ∈ α)
    (hb : ZFSet.pair ξ b ∈ y) : ZFSet.pair ξ b ∈ x := by
  obtain ⟨c, hc⟩ := hx.total hξ
  rwa [hy.uniq hb (h hc)]

/-- Domains of a binary sequence are unique. -/
theorem Bin.dom_eq (hx : Bin α x) : dom x = α := dom_eq_of_isFunc hx

private theorem mem_cut (hx : Bin α x) :
    ZFSet.pair ξ b ∈ restrictBin x β ↔ ZFSet.pair ξ b ∈ x ∧ ξ ∈ β := by
  rw [mem_restrictBin]
  constructor
  · rintro ⟨h, η, hη, c, -, he⟩
    exact ⟨h, (ZFSet.pair_inj.mp he).1 ▸ hη⟩
  exact fun ⟨h, hξ⟩ ↦ ⟨h, ξ, hξ, b, hx.digit h, rfl⟩

/-! ### Almost inclusion -/

/-- All but finitely many members of the first set belong to the second. -/
private def Near (x w : ZFSet.{u}) : Prop := Set.Finite {z | z ∈ x ∧ z ∉ w}

private theorem near_of_subset (h : x ⊆ w) : Near x w :=
  Set.finite_empty.subset fun _ hz ↦ hz.2 (h hz.1)

private theorem Near.mono (hy : Near y w) (h : x ⊆ y) : Near x w :=
  Set.Finite.subset hy fun _ hz ↦ ⟨h hz.1, hz.2⟩

private theorem Near.trans (hx : Near x y) (hy : Near y z) : Near x z := by
  refine (Set.Finite.union hx hy).subset fun p hp ↦ ?_
  by_cases h : p ∈ y
  · exact Or.inr ⟨h, hp.2⟩
  exact Or.inl ⟨hp.1, h⟩

private theorem Near.union (hx : Near x w) (hy : Near y w) (hz : z ⊆ x ∪ y) : Near z w := by
  refine (Set.Finite.union hx hy).subset fun p hp ↦ ?_
  exact (ZFSet.mem_union.mp (hz hp.1)).imp (⟨·, hp.2⟩) (⟨·, hp.2⟩)

private theorem near_left (hx : Bin α x) (hu : Bin β u) (hw : Bin γ w) (h : α ⊆ β)
    (hxw : Near x w) (huw : Near u w) : Near x u := by
  have hf : Set.Finite {z | z ∈ x ∧ z ∈ w ∧ z ∉ u} := by
    refine CohenSymmetry.finite_relation huw
      (fun p q ↦ ∃ ξ b c, p = ZFSet.pair ξ b ∧ q = ZFSet.pair ξ c ∧ q ∈ x) ?_ ?_
    · rintro _ - _ _ ⟨ξ, b, c, rfl, rfl, hc⟩ ⟨η, b', c', he, rfl, hc'⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      rw [hx.uniq hc hc']
    rintro z ⟨hzx, hzw, hzu⟩
    obtain ⟨ξ, hξ, c, -, rfl⟩ := hx.cases hzx
    obtain ⟨b, hb⟩ := hu.total (h hξ)
    exact ⟨_, ⟨hb, fun hb' ↦ hzu (hw.uniq hb' hzw ▸ hb)⟩, ξ, b, c, rfl, rfl, hzx⟩
  refine (Set.Finite.union hxw hf).subset fun p hp ↦ ?_
  by_cases h : p ∈ w
  · exact Or.inr ⟨hp.1, h, hp.2⟩
  exact Or.inl ⟨hp.1, h⟩

variable {M : Set ZFSet.{u}} [TransitiveModel M]

private theorem near_iff (hx : x ∈ M) (hw : w ∈ M) : IsFiniteIn M (x \ w) ↔ Near x w := by
  have he : {z | z ∈ x \ w} = {z | z ∈ x ∧ z ∉ w} := by
    ext z
    exact ZFSet.mem_sdiff
  constructor
  · intro h
    have := CohenSymmetry.finite_out h
    rwa [he] at this
  exact fun h ↦ CohenSymmetry.finite_in (sdiff_mem hx hw) (he ▸ h)

private theorem near_def (i j : ℕ) : DefinablePred M (fun ρ ↦ Near (ρ i) (ρ j)) :=
  (PPointLimit.def_sdiff (V := M) (R := fun ρ ↦ IsFiniteIn M (ρ 0))
    definable1_isFiniteIn i j).of_iff fun _ hρ ↦ near_iff (hρ i) (hρ j)

private theorem two_mem : zfNat.{u} 2 ∈ M := trans omega_mem (zfNat_mem_omega 2)

private theorem bin_def (i j : ℕ) : DefinablePred M (fun ρ ↦ Bin (ρ i) (ρ j)) :=
  ((delta0Pred_isFunc (two_mem (M := M))).toDefinable.reindex
    (fun | 0 => i | _ => j)).of_iff fun _ _ ↦ Iff.rfl

/-- Membership in the set of countable binary sequences. -/
theorem mem_binSeqsIn : x ∈ binSeqsIn M ↔ x ∈ M ∧ ∃ α ∈ aleph1In M, Bin α x := by
  unfold binSeqsIn
  rw [ZFSet.mem_sep, mem_powersetIn (prod_mem aleph1In_mem two_mem)]
  refine ⟨fun h ↦ ⟨h.1.1, h.2⟩, fun ⟨h, α, hα, hx⟩ ↦ ⟨⟨h, fun z hz ↦ ?_⟩, α, hα, hx⟩⟩
  obtain ⟨ξ, hξ, b, hb, rfl⟩ := hx.cases hz
  exact ZFSet.pair_mem_prod.mpr ⟨isOrdinal_aleph1In.isTransitive.mem_trans hξ hα, hb⟩

/-- A definable injective total relation into a countable set shows countability. -/
theorem countable_of_relation {P Q : ZFSet.{u}} (hP : P ∈ M) (hQ : Q ∈ M)
    (hc : IsCountableIn M Q) {R : ZFSet.{u} → ZFSet.{u} → Prop} (hR : Definable2 M R)
    (ht : ∀ p ∈ P, ∃ q ∈ Q, R p q) (hi : ∀ p ∈ P, ∀ p' ∈ P, ∀ q ∈ Q, R p q → R p' q → p = p') :
    IsCountableIn M P := by
  obtain ⟨F, hF, hf, hs⟩ := exists_selector_of_definable hP hQ hR ht
  refine isCountableIn_of_hasInjectionIn hP hQ ⟨F, hF, hf, ?_⟩ hc
  intro p hp p' hp' q hq h h'
  have e := apply_eq_of_mem (isFunction_of_isFunc hf) h
  have e' := apply_eq_of_mem (isFunction_of_isFunc hf) h'
  exact hi p hp p' hp' q hq (e ▸ hs p hp) (e' ▸ hs p' hp')

/-! ### Splicing -/

private def splice (β v y : ZFSet.{u}) : ZFSet.{u} := v ∪ (y \ restrictBin y β)

private theorem mem_splice (hy : Bin γ y) : ZFSet.pair ξ b ∈ splice β v y ↔
    ZFSet.pair ξ b ∈ v ∨ (ZFSet.pair ξ b ∈ y ∧ ξ ∉ β) := by
  rw [splice, ZFSet.mem_union, ZFSet.mem_sdiff, mem_cut hy]
  tauto

private theorem splice_mem (hv : v ∈ M) (hy : y ∈ M) (hβ : β ∈ M) : splice β v y ∈ M :=
  union_mem hv (sdiff_mem hy (restrictBin_mem hy hβ))

private theorem splice_subset : splice β v y ⊆ v ∪ y := by
  intro z hz
  rw [splice, ZFSet.mem_union, ZFSet.mem_sdiff] at hz
  exact ZFSet.mem_union.mpr (hz.imp_right And.left)

private theorem subset_splice : v ⊆ splice β v y := fun _ hz ↦ ZFSet.mem_union.mpr (Or.inl hz)

private theorem splice_bin (hv : Bin β v) (hy : Bin γ y) (h : β ⊆ γ) :
    Bin γ (splice β v y) := by
  refine .mk (fun z hz ↦ ?_) (fun ξ hξ ↦ ?_) fun ξ b c hb hc ↦ ?_
  · rcases ZFSet.mem_union.mp (splice_subset hz) with hz | hz
    · obtain ⟨ξ, hξ, b, hb, rfl⟩ := hv.cases hz
      exact ⟨ξ, h hξ, b, hb, rfl⟩
    exact hy.cases hz
  · by_cases hβ : ξ ∈ β
    · obtain ⟨b, hb⟩ := hv.total hβ
      exact ⟨b, subset_splice hb⟩
    obtain ⟨b, hb⟩ := hy.total hξ
    exact ⟨b, (mem_splice hy).mpr (Or.inr ⟨hb, hβ⟩)⟩
  rcases (mem_splice hy).mp hb with hb | hb <;> rcases (mem_splice hy).mp hc with hc | hc
  · exact hv.uniq hb hc
  · exact (hc.2 (hv.idx hb)).elim
  · exact (hb.2 (hv.idx hc)).elim
  exact hy.uniq hb.1 hc.1

/-! ### The recursion -/

/-- A finite modification of an entry of `r` with index below `α`. -/
private def Below (M : Set ZFSet.{u}) [TransitiveModel M] (α r x : ZFSet.{u}) : Prop :=
  ∃ β ∈ α, ∃ v ∈ binSeqsIn M, ZFSet.pair β v ∈ r ∧ Bin β x ∧ Near x v

private theorem below_def : DefinablePred M (fun ρ ↦ Below M (ρ 0) (ρ 1) (ρ 2)) := by
  have ht := TransitiveModel.trans (M := M)
  have hn := TransitiveModel.nonempty (M := M)
  exact (DefinablePred.bex ht 0 (DefinablePred.bex_const ht binSeqsIn_mem
    ((Delta0Pred.pair_mem ht hn 1 0 3).toDefinable.and
      ((bin_def 1 4).and (near_def 4 0))))).of_iff fun _ _ ↦ Iff.rfl

/-- The nodes built so far. -/
private def lower (M : Set ZFSet.{u}) [TransitiveModel M] (α r : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (Below M α r) (binSeqsIn M)

private theorem lower_mem {r : ZFSet.{u}} (hα : α ∈ M) (hr : r ∈ M) : lower M α r ∈ M :=
  sep_mem_of_definable (((below_def.spec hα).spec hr).of_iff fun _ _ ↦ Iff.rfl) binSeqsIn_mem

private theorem lower_countable {r : ZFSet.{u}} (hα : α ∈ aleph1In M) (hr : r ∈ M)
    (hf : IsFunction r) : IsCountableIn M (lower M α r) := by
  have ht := TransitiveModel.trans (M := M)
  have hn := TransitiveModel.nonempty (M := M)
  have ha := ht aleph1In_mem hα
  have hA := prod_mem ha (two_mem (M := M))
  have hAc : IsCountableIn M (ZFSet.prod α (zfNat.{u} 2)) :=
    isCountableIn_prod ha two_mem (isCountableIn_of_mem_aleph1In hα)
      (hasInjectionIn_of_subset two_mem (isOrdinal_omega.isTransitive _ (zfNat_mem_omega 2)))
  let F := nsvFinSubsetsIn M (ZFSet.prod α (zfNat.{u} 2))
  have hF : F ∈ M := nsvFinSubsetsIn_mem hA
  let R (x p : ZFSet.{u}) := ∃ β ∈ α, ∃ v ∈ binSeqsIn M, ∃ a ∈ F, p = ZFSet.pair β a ∧
    ZFSet.pair β v ∈ r ∧ Bin β x ∧ (∀ z ∈ a, z ∈ x ∧ z ∉ v) ∧ ∀ z ∈ x, z ∉ v → z ∈ a
  have hR : Definable2 M R := by
    refine (DefinablePred.bex_const ht ha (DefinablePred.bex_const ht binSeqsIn_mem
      (DefinablePred.bex_const ht hF ((Delta0Pred.isPair ht hn 2 0 4).toDefinable.and
        ((Delta0Pred.pair_mem_const ht hn hr 2 1).toDefinable.and ((bin_def 2 3).and
          ((DefinablePred.ball ht 0 ((DefinablePred.mem hn 0 4).and
            (DefinablePred.mem hn 0 2).not)).and
            (DefinablePred.ball ht 3 ((DefinablePred.mem hn 0 2).not.imp
              (DefinablePred.mem hn 0 1)))))))))).of_iff fun _ _ ↦ Iff.rfl
  refine countable_of_relation (lower_mem ha hr) (prod_mem ha hF)
    (isCountableIn_prod ha hF (isCountableIn_of_mem_aleph1In hα)
      (isCountableIn_nsvFinSubsetsIn hA hAc)) hR ?_ ?_
  · intro x hx
    obtain ⟨hx, β, hβ, v, hv, hr, hb, hnear⟩ := ZFSet.mem_sep.mp hx
    have hxM := ht binSeqsIn_mem hx
    have hvM := ht binSeqsIn_mem hv
    have h : x \ v ∈ F := by
      refine (mem_nsvFinSubsetsIn hA).mpr ⟨sdiff_mem hxM hvM, fun z hz ↦ ?_,
        (near_iff hxM hvM).mpr hnear⟩
      obtain ⟨ξ, hξ, b, hb', rfl⟩ := hb.cases (ZFSet.mem_sdiff.mp hz).1
      exact ZFSet.pair_mem_prod.mpr
        ⟨(isOrdinal_aleph1In.mem hα).isTransitive.mem_trans hξ hβ, hb'⟩
    exact ⟨_, ZFSet.pair_mem_prod.mpr ⟨hβ, h⟩, β, hβ, v, hv, _, h, rfl, hr, hb,
      fun z hz ↦ ZFSet.mem_sdiff.mp hz, fun z hz hz' ↦ ZFSet.mem_sdiff.mpr ⟨hz, hz'⟩⟩
  rintro x - y - p - ⟨β, -, v, hvb, a, -, rfl, hv, hx, h₁, h₂⟩
    ⟨β', -, v', -, a', -, he, hv', hy, h₁', h₂'⟩
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
  obtain rfl := hf.2 _ _ _ hv hv'
  obtain ⟨-, _, -, hvb⟩ := mem_binSeqsIn.mp hvb
  have key {x y : ZFSet.{u}} (hx : Bin β x) (hy : Bin β y) (h₁ : ∀ z ∈ a, z ∈ x ∧ z ∉ v)
      (h₂ : ∀ z ∈ x, z ∉ v → z ∈ a) (h₁' : ∀ z ∈ a, z ∈ y ∧ z ∉ v)
      (h₂' : ∀ z ∈ y, z ∉ v → z ∈ a) : x ⊆ y := by
    intro z hz
    by_cases hzv : z ∈ v
    · obtain ⟨ξ, hξ, b, -, rfl⟩ := hx.cases hz
      obtain ⟨c, hc⟩ := hy.total hξ
      by_cases hcv : ZFSet.pair ξ c ∈ v
      · rwa [hvb.uniq hzv hcv]
      · rwa [hx.uniq hz (h₁ _ (h₂' _ hc hcv)).1]
    exact (h₁' _ (h₂ _ hz hzv)).1
  exact ZFSet.ext fun z ↦ ⟨fun h ↦ key hx hy h₁ h₂ h₁' h₂' h, fun h ↦ key hy hx h₁' h₂' h₁ h₂ h⟩

/-! ### Limit levels -/

private theorem exists_limit_branch {f : ZFSet.{u} → ZFSet.{u}} {P D : ZFSet.{u}}
    (hα : α ∈ aleph1In M) (hl : IsLimitOrdinal α) (hP : P ∈ M) (hPc : IsCountableIn M P)
    (hf : ∀ β ∈ α, f β ∈ M ∧ Bin β (f β) ∧ ∀ γ ∈ β, Near (f γ) (f β))
    (hPm : ∀ x, x ∈ P ↔ x ∈ M ∧ ∃ β ∈ α, Bin β x ∧ Near x (f β))
    (hD : D ∈ M) (hDP : D ⊆ P) (hd : ∀ x ∈ P, ∃ y ∈ D, x ⊆ y) :
    ∃ w ∈ M, Bin α w ∧ (∀ β ∈ α, Near (f β) w) ∧
      ∀ x ∈ M, Bin α x → Near x w → ∃ d ∈ D, d ⊆ x := by
  have ht := TransitiveModel.trans (M := M)
  have hn := TransitiveModel.nonempty (M := M)
  have ha := ht aleph1In_mem hα
  have ho := hl.1
  have hfn {β γ} (hγ : γ ∈ α) (h : β ⊆ γ) (hβ : β ∈ α) : Near (f β) (f γ) := by
    rcases (ho.mem hβ).mem_trichotomous (ho.mem hγ) with h' | rfl | h'
    · exact (hf γ hγ).2.2 β h'
    · exact near_of_subset fun _ h ↦ h
    exact (ZFSet.mem_irrefl _ (h h')).elim
  have hsp {β γ v y} (hγ : γ ∈ α) (hv : v ∈ P) (hvb : Bin β v) (hy : y ∈ P) (hyb : Bin γ y)
      (h : β ⊆ γ) : splice β v y ∈ P := by
    obtain ⟨hvM, β', hβ', hvb', hvn⟩ := (hPm v).mp hv
    obtain rfl := hvb.dom_eq.symm.trans hvb'.dom_eq
    obtain ⟨hyM, γ', -, hyb', hyn⟩ := (hPm y).mp hy
    obtain rfl := hyb.dom_eq.symm.trans hyb'.dom_eq
    exact (hPm _).mpr ⟨splice_mem hvM hyM (ht ha hβ'), γ, hγ, splice_bin hvb hyb h,
      (hvn.trans (hfn hγ h hβ')).union hyn splice_subset⟩
  have hfP {β} (hβ : β ∈ α) : f β ∈ P :=
    (hPm _).mpr ⟨(hf β hβ).1, β, hβ, (hf β hβ).2.1, near_of_subset fun _ h ↦ h⟩
  have h0 : ∅ ∈ α := by
    rcases ho.mem_trichotomous (isOrdinal_zfNat.{u} 0) with h | h | h
    · exact (ZFSet.notMem_empty _ h).elim
    · exact (hl.2.1 h).elim
    exact h
  obtain ⟨e, he, hes⟩ := exists_surjection_omega_of_isCountableIn hP hP (fun _ h ↦ h) hPc
    ⟨_, hfP h0⟩
  replace he := (mem_funsIn omega_mem hP).mp he
  have h2 := two_mem (M := M)
  let R (k x y : ZFSet.{u}) : Prop := (∀ z ∈ x, z ∈ y) ∧ ∃ v ∈ P, ZFSet.pair k v ∈ e ∧
    ∃ β ∈ α, Bin β v ∧ ∃ γ ∈ α, Bin γ y ∧ (∀ ξ ∈ β, ξ ∈ γ) ∧ ∃ d ∈ D, ∀ z ∈ d, z ∈ v ∨
      (z ∈ y ∧ ¬ ∃ ξ ∈ β, ∃ b ∈ zfNat.{u} 2, z = ZFSet.pair ξ b)
  have hR : Definable3 M R := by
    refine ((DefinablePred.ball ht 1 (DefinablePred.mem hn 0 3)).and
      (DefinablePred.bex_const ht hP ((Delta0Pred.pair_mem_const ht hn he.1 1 0).toDefinable.and
        (DefinablePred.bex_const ht ha ((bin_def 0 1).and (DefinablePred.bex_const ht ha
          ((bin_def 0 5).and ((DefinablePred.ball ht 1 (DefinablePred.mem hn 0 1)).and
            (DefinablePred.bex_const ht hD (DefinablePred.ball ht 0
              ((DefinablePred.mem hn 0 4).or ((DefinablePred.mem hn 0 7).and
                (DefinablePred.bex ht 3 (DefinablePred.bex_const ht h2
                  (Delta0Pred.isPair ht hn 1 0 2).toDefinable)).not)))))))))))).of_iff
      fun _ _ ↦ Iff.rfl
  have htot : ∀ k ∈ ZFSet.omega, ∀ x ∈ P, ∃ y ∈ P, R k x y := by
    intro k hk x hx
    obtain ⟨v, hkv, -⟩ := he.2.2 k hk
    have hv := (ZFSet.pair_mem_prod.mp (he.2.1 hkv)).2
    obtain ⟨-, β, hβ, hvb, -⟩ := (hPm v).mp hv
    obtain ⟨-, η, hη, hxb, -⟩ := (hPm x).mp hx
    obtain ⟨γ, hγ, hβγ, hηγ⟩ : ∃ γ ∈ α, β ⊆ γ ∧ η ⊆ γ := by
      rcases (ho.mem hβ).mem_trichotomous (ho.mem hη) with h | rfl | h
      · exact ⟨η, hη, (ho.mem hη).isTransitive _ h, fun _ h ↦ h⟩
      · exact ⟨β, hβ, fun _ h ↦ h, fun _ h ↦ h⟩
      exact ⟨β, hβ, fun _ h ↦ h, (ho.mem hβ).isTransitive _ h⟩
    have hy := hsp hγ hx hxb (hfP hγ) (hf γ hγ).2.1 hηγ
    have hyb := splice_bin hxb (hf γ hγ).2.1 hηγ
    have hxy : x ⊆ splice η x (f γ) := subset_splice
    generalize splice η x (f γ) = y at hy hyb hxy
    have hs := hsp hγ hv hvb hy hyb hβγ
    have hsb := splice_bin hvb hyb hβγ
    obtain ⟨d, hdD, hsd⟩ := hd _ hs
    obtain ⟨-, δ, hδ, hdb, -⟩ := (hPm d).mp (hDP hdD)
    have hγδ := hsb.dom_subset hdb hsd
    refine ⟨_, hsp hδ hy hyb (hDP hdD) hdb hγδ, fun z hz ↦ subset_splice (hxy hz),
      v, hv, hkv, β, hβ, hvb, δ, hδ, splice_bin hyb hdb hγδ, fun _ h ↦ hγδ (hβγ h),
      d, hdD, fun z hz ↦ ?_⟩
    obtain ⟨ξ, hξ, b, hb, rfl⟩ := hdb.cases hz
    by_cases hξβ : ξ ∈ β
    · have := hsb.mem_of_subset hdb hsd (hβγ hξβ) hz
      exact ((mem_splice hyb).mp this).imp_right fun h ↦ (h.2 hξβ).elim
    refine Or.inr ⟨(mem_splice hdb).mpr ?_, ?_⟩
    · by_cases hξγ : ξ ∈ γ
      · have := hsb.mem_of_subset hdb hsd hξγ hz
        exact Or.inl (((mem_splice hyb).mp this).elim (fun h ↦ (hξβ (hvb.idx h)).elim) (·.1))
      exact Or.inr ⟨hz, hξγ⟩
    rintro ⟨η, hη, c, -, h⟩
    exact hξβ ((ZFSet.pair_inj.mp h).1 ▸ hη)
  obtain ⟨g, hg, hgf, -, hgs⟩ := exists_sequence_of_definable hP (hfP h0) hR htot
  let G (n : ℕ) := apply g (zfNat.{u} n)
  have hGP (n : ℕ) : G n ∈ P := apply_mem_codomain hgf (zfNat_mem_omega n)
  have hGs (n : ℕ) : R (zfNat.{u} n) (G n) (G (n + 1)) := hgs _ (zfNat_mem_omega n)
  have hGm : ∀ m n, m ≤ n → G m ⊆ G n := fun m n h ↦ by
    induction n, h using Nat.le_induction with
    | base => exact fun _ h ↦ h
    | succ n _ ih => exact fun z hz ↦ (hGs n).1 z (ih hz)
  let w := ZFSet.sUnion (ran g)
  have hw (z) : z ∈ w ↔ ∃ n, z ∈ G n := by
    rw [ZFSet.mem_sUnion]
    constructor
    · rintro ⟨y, hy, hz⟩
      obtain ⟨k, hk⟩ := mem_ran.mp hy
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp (ZFSet.pair_mem_prod.mp (hgf.1 hk)).1
      exact ⟨n, by rwa [show G n = y from apply_eq_of_mem (isFunction_of_isFunc hgf) hk]⟩
    rintro ⟨n, hz⟩
    exact ⟨_, mem_ran.mpr ⟨_, pair_apply_mem (isFunction_of_isFunc hgf)
      ((dom_eq_of_isFunc hgf).symm ▸ zfNat_mem_omega n)⟩, hz⟩
  have hGw (n) : G n ⊆ w := fun z hz ↦ (hw z).mpr ⟨n, hz⟩
  have hcov (v) (hv : v ∈ P) : ∃ n, ZFSet.pair (zfNat.{u} n) v ∈ e := by
    obtain ⟨k, hk, hkv⟩ := hes v hv
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hk
    exact ⟨n, hkv⟩
  have hev {n : ℕ} {v v'} (h : ZFSet.pair (zfNat.{u} n) v ∈ e)
      (h' : ZFSet.pair (zfNat.{u} n) v' ∈ e) : v = v' :=
    (isFunction_of_isFunc he.2).2 _ _ _ h h'
  have hlong (β) (hβ : β ∈ α) : ∃ n, ∃ γ ∈ α, β ⊆ γ ∧ Bin γ (G n) := by
    obtain ⟨n, hn⟩ := hcov _ (hfP hβ)
    obtain ⟨-, v, -, hv, β', -, hvb, γ, hγ, hγb, h, -⟩ := hGs n
    obtain rfl := hev hn hv
    obtain rfl := (hf β hβ).2.1.dom_eq.symm.trans hvb.dom_eq
    exact ⟨n + 1, γ, hγ, h, hγb⟩
  have hGb (n) : ∃ β ∈ α, Bin β (G n) := by
    obtain ⟨-, β, hβ, h, -⟩ := (hPm _).mp (hGP n)
    exact ⟨β, hβ, h⟩
  have hwb : Bin α w := by
    refine .mk (fun z hz ↦ ?_) (fun ξ hξ ↦ ?_) fun ξ b c hb hc ↦ ?_
    · obtain ⟨n, hz⟩ := (hw z).mp hz
      obtain ⟨β, hβ, h⟩ := hGb n
      obtain ⟨ξ, hξ, b, hb, rfl⟩ := h.cases hz
      exact ⟨ξ, ho.isTransitive.mem_trans hξ hβ, b, hb, rfl⟩
    · obtain ⟨n, γ, -, h, hb⟩ := hlong _ (hl.2.2 ξ hξ)
      obtain ⟨b, hb⟩ := hb.total (h (ZFSet.mem_insert _ _))
      exact ⟨b, hGw n hb⟩
    obtain ⟨m, hb⟩ := (hw _).mp hb
    obtain ⟨n, hc⟩ := (hw _).mp hc
    obtain ⟨β, -, h⟩ := hGb (max m n)
    exact h.uniq (hGm _ _ (le_max_left _ _) hb) (hGm _ _ (le_max_right _ _) hc)
  have hnear (β) (hβ : β ∈ α) : Near (f β) w := by
    obtain ⟨n, γ, hγ, h, hb⟩ := hlong β hβ
    obtain ⟨-, γ', -, hb', hn'⟩ := (hPm _).mp (hGP n)
    obtain rfl := hb.dom_eq.symm.trans hb'.dom_eq
    exact (near_left (hf β hβ).2.1 hb (hf γ hγ).2.1 h (hfn hγ h hβ) hn').trans
      (near_of_subset (hGw n))
  refine ⟨w, sUnion_mem (ran_mem hg), hwb, hnear, fun x hx hxb hxw ↦ ?_⟩
  obtain ⟨β, hβ, hsub⟩ : ∃ β ∈ α, ∀ ξ b, ZFSet.pair ξ b ∈ x → ZFSet.pair ξ b ∉ w → ξ ∈ β := by
    suffices h : ∀ s : Set ZFSet.{u}, s.Finite → s ⊆ {z | z ∈ x} →
        ∃ β ∈ α, ∀ ξ b, ZFSet.pair ξ b ∈ s → ξ ∈ β by
      obtain ⟨β, hβ, h⟩ := h _ hxw fun _ h ↦ h.1
      exact ⟨β, hβ, fun ξ b hz hz' ↦ h ξ b ⟨hz, hz'⟩⟩
    intro s hs
    induction s, hs using Set.Finite.induction_on with
    | empty => exact fun _ ↦ ⟨_, h0, fun _ _ h ↦ h.elim⟩
    | @insert z s _ _ ih =>
      intro hsx
      obtain ⟨β, hβ, h⟩ := ih fun _ h ↦ hsx (Or.inr h)
      obtain ⟨ξ, hξ, b, -, rfl⟩ := hxb.cases (hsx (Or.inl rfl))
      rcases (ho.mem hβ).mem_trichotomous (ho.mem hξ) with h' | rfl | h'
      · refine ⟨_, hl.2.2 ξ hξ, fun η c hc ↦ ?_⟩
        rcases hc with hc | hc
        · exact (ZFSet.pair_inj.mp hc).1 ▸ ZFSet.mem_insert _ _
        exact ZFSet.mem_insert_of_mem _ ((ho.mem hξ).isTransitive.mem_trans (h _ _ hc) h')
      · refine ⟨_, hl.2.2 β hβ, fun η c hc ↦ ?_⟩
        rcases hc with hc | hc
        · exact (ZFSet.pair_inj.mp hc).1 ▸ ZFSet.mem_insert _ _
        exact ZFSet.mem_insert_of_mem _ (h _ _ hc)
      refine ⟨β, hβ, fun η c hc ↦ ?_⟩
      rcases hc with hc | hc
      · exact (ZFSet.pair_inj.mp hc).1 ▸ h'
      exact h _ _ hc
  have hβα : β ⊆ α := ho.isTransitive _ hβ
  have hvb : Bin β (restrictBin x β) := restrictBin_isFunc hβα hxb
  have hvP : restrictBin x β ∈ P := (hPm _).mpr ⟨restrictBin_mem hx (ht ha hβ), β, hβ, hvb,
    near_left hvb (hf β hβ).2.1 hwb (fun _ h ↦ h) (hxw.mono (restrictBin_subset _ _))
      (hnear β hβ)⟩
  obtain ⟨n, hn⟩ := hcov _ hvP
  obtain ⟨-, v, -, hv, β', -, hvb', -, -, -, -, d, hd, h⟩ := hGs n
  obtain rfl := hev hn hv
  obtain rfl := hvb.dom_eq.symm.trans hvb'.dom_eq
  refine ⟨d, hd, fun z hz ↦ ?_⟩
  rcases h z hz with h | ⟨h, h'⟩
  · exact restrictBin_subset _ _ h
  have hzw := hGw _ h
  obtain ⟨ξ, hξ, b, hb, rfl⟩ := hwb.cases hzw
  obtain ⟨c, hc⟩ := hxb.total hξ
  by_cases hcw : ZFSet.pair ξ c ∈ w
  · rwa [hwb.uniq hzw hcw]
  exact (h' ⟨ξ, hsub _ _ hc hcw, b, hb, rfl⟩).elim

/-! ### The tree -/

/-- The part of the lower tree guessed by the diamond sequence. -/
private def Guess (M : Set ZFSet.{u}) [TransitiveModel M] (D e α r a : ZFSet.{u}) : Prop :=
  Below M α r a ∧ ∃ ξ ∈ aleph1In M, ZFSet.pair a ξ ∈ e ∧
    ∃ s ∈ powersetIn M (aleph1In M), ZFSet.pair α s ∈ D ∧ ξ ∈ s

/-- Requirements on the sequence chosen at a level. -/
private def Good (M : Set ZFSet.{u}) [TransitiveModel M] (D e α r w : ZFSet.{u}) : Prop :=
  Bin α w ∧ (∀ β ∈ α, ∀ v ∈ binSeqsIn M, ZFSet.pair β v ∈ r → Near v w) ∧
    (IsLimitOrdinal α →
      (∀ x ∈ binSeqsIn M, Below M α r x →
        ∃ a ∈ binSeqsIn M, Guess M D e α r a ∧ ((∀ z ∈ a, z ∈ x) ∨ ∀ z ∈ x, z ∈ a)) →
      ∀ x ∈ binSeqsIn M, Bin α x → Near x w →
        ∃ a ∈ binSeqsIn M, Guess M D e α r a ∧ ∀ z ∈ a, z ∈ x)

variable {D e : ZFSet.{u}}

private theorem guess_def (hD : D ∈ M) (he : e ∈ M) (i j k : ℕ) :
    DefinablePred M (fun ρ ↦ Guess M D e (ρ i) (ρ j) (ρ k)) := by
  have ht := TransitiveModel.trans (M := M)
  have hn := TransitiveModel.nonempty (M := M)
  exact ((below_def.reindex (fun | 0 => i | 1 => j | _ => k)).and
    (DefinablePred.bex_const ht aleph1In_mem
      ((Delta0Pred.pair_mem_const ht hn he (k + 1) 0).toDefinable.and
        (DefinablePred.bex_const ht (powersetIn_mem aleph1In_mem)
          ((Delta0Pred.pair_mem_const ht hn hD (i + 2) 0).toDefinable.and
            (DefinablePred.mem hn 1 0)))))).of_iff fun _ _ ↦ Iff.rfl

private theorem limit_def (i : ℕ) : DefinablePred M (fun ρ ↦ IsLimitOrdinal (ρ i)) := by
  have ht := TransitiveModel.trans (M := M)
  have hn := TransitiveModel.nonempty (M := M)
  refine ((Delta0Pred.isOrdinal ht hn i).and ((Delta0Pred.isEmpty ht hn i).not.and
    (Delta0Pred.ball ht i (Delta0Pred.bex ht (i + 1)
      (Delta0Pred.isSucc ht hn 1 0))))).toDefinable.of_iff fun ρ _ ↦ ?_
  exact and_congr_right fun _ ↦ and_congr_right fun _ ↦ forall_congr' fun β ↦
    imp_congr_right fun _ ↦ ⟨fun ⟨s, hs, h⟩ ↦ h ▸ hs, fun hs ↦ ⟨insert β β, hs, rfl⟩⟩

private theorem good_def (hD : D ∈ M) (he : e ∈ M) : Definable3 M (Good M D e) := by
  have ht := TransitiveModel.trans (M := M)
  have hn := TransitiveModel.nonempty (M := M)
  have hb := binSeqsIn_mem (M := M)
  exact ((bin_def 0 2).and ((DefinablePred.ball ht 0 (DefinablePred.ball_const ht hb
    ((Delta0Pred.pair_mem ht hn 1 0 3).toDefinable.imp (near_def 0 4)))).and
    ((limit_def 0).imp ((DefinablePred.ball_const ht hb
      ((below_def.reindex (fun | 0 => 1 | 1 => 2 | _ => 0)).imp
        (DefinablePred.bex_const ht hb ((guess_def hD he 2 3 0).and
          ((DefinablePred.ball ht 0 (DefinablePred.mem hn 0 2)).or
            (DefinablePred.ball ht 1 (DefinablePred.mem hn 0 1))))))).imp
      (DefinablePred.ball_const ht hb ((bin_def 1 0).imp ((near_def 0 3).imp
        (DefinablePred.bex_const ht hb ((guess_def hD he 2 3 0).and
          (DefinablePred.ball ht 0 (DefinablePred.mem hn 0 2))))))))))).of_iff
    fun _ _ ↦ Iff.rfl

private theorem exists_good {f : ZFSet.{u} → ZFSet.{u}} {r : ZFSet.{u}} (hD : D ∈ M)
    (he : e ∈ M) (hα : α ∈ aleph1In M) (hr : r ∈ M)
    (hrm : ∀ p, p ∈ r ↔ ∃ β ∈ α, p = ZFSet.pair β (f β))
    (hf : ∀ β ∈ α, f β ∈ binSeqsIn M ∧ Bin β (f β) ∧ ∀ γ ∈ β, Near (f γ) (f β)) :
    ∃ w ∈ binSeqsIn M, Good M D e α r w := by
  have ht := TransitiveModel.trans (M := M)
  have hn := TransitiveModel.nonempty (M := M)
  have ha := ht aleph1In_mem hα
  have hB := binSeqsIn_mem (M := M)
  have ho := isOrdinal_aleph1In.mem hα
  have hval {β v} (h : ZFSet.pair β v ∈ r) : β ∈ α ∧ v = f β := by
    obtain ⟨γ, hγ, he⟩ := (hrm _).mp h
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact ⟨hγ, rfl⟩
  have hbelow (x) : Below M α r x ↔ ∃ β ∈ α, Bin β x ∧ Near x (f β) := by
    constructor
    · rintro ⟨β, hβ, v, -, hv, hx, h⟩
      obtain ⟨-, rfl⟩ := hval hv
      exact ⟨β, hβ, hx, h⟩
    exact fun ⟨β, hβ, hx, h⟩ ↦ ⟨β, hβ, _, (hf β hβ).1, (hrm _).mpr ⟨β, hβ, rfl⟩, hx, h⟩
  by_cases h0 : α = ∅
  · subst h0
    have hb : Bin ∅ ∅ := .mk (fun z h ↦ (ZFSet.notMem_empty _ h).elim)
      (fun z h ↦ (ZFSet.notMem_empty _ h).elim) (fun _ _ _ h ↦ (ZFSet.notMem_empty _ h).elim)
    exact ⟨∅, mem_binSeqsIn.mpr ⟨empty_mem M, _, hα, hb⟩, hb,
      fun _ h ↦ (ZFSet.notMem_empty _ h).elim, fun h ↦ (h.2.1 rfl).elim⟩
  by_cases hs : ∃ β ∈ α, α = insert β β
  · obtain ⟨β, hβ, rfl⟩ := hs
    obtain ⟨hfβ, hfb, hfn⟩ := hf β hβ
    have hz : (∅ : ZFSet.{u}) ∈ zfNat.{u} 2 := zfNat_mem_iff (m := 0).mpr (by omega)
    have hb : Bin (insert β β) (insert (ZFSet.pair β ∅) (f β)) :=
      insert_bin_isFunc (ho.mem hβ) hfb hz
    refine ⟨_, mem_binSeqsIn.mpr ⟨insert_mem (pair_mem (ht ha hβ) (empty_mem M))
      (ht hB hfβ), _, hα, hb⟩, hb, fun γ hγ v _ hv ↦ ?_, fun h ↦ ?_⟩
    · obtain ⟨-, rfl⟩ := hval hv
      have hsub : f β ⊆ insert (ZFSet.pair β ∅) (f β) := fun _ h ↦ ZFSet.mem_insert_of_mem _ h
      rcases ZFSet.mem_insert_iff.mp hγ with rfl | hγ
      · exact near_of_subset hsub
      exact (hfn γ hγ).trans (near_of_subset hsub)
    exact (ZFSet.mem_irrefl _ (h.2.2 β hβ)).elim
  have hl : IsLimitOrdinal α := by
    refine ⟨ho, h0, fun β hβ ↦ ?_⟩
    rcases (ZFSet.isOrdinal_succ (ho.mem hβ)).mem_trichotomous ho with h | h | h
    · exact h
    · exact (hs ⟨β, hβ, h.symm⟩).elim
    rcases ZFSet.mem_insert_iff.mp h with rfl | h
    · exact (ZFSet.mem_irrefl _ hβ).elim
    exact (ZFSet.mem_asymm hβ h).elim
  let P := lower M α r
  have hP : P ∈ M := lower_mem ha hr
  have hPm (x) : x ∈ P ↔ x ∈ M ∧ ∃ β ∈ α, Bin β x ∧ Near x (f β) := by
    refine ZFSet.mem_sep.trans ?_
    rw [hbelow, mem_binSeqsIn]
    exact ⟨fun h ↦ ⟨h.1.1, h.2⟩, fun ⟨hx, β, hβ, hb, h⟩ ↦
      ⟨⟨hx, β, isOrdinal_aleph1In.isTransitive.mem_trans hβ hα, hb⟩, β, hβ, hb, h⟩⟩
  have hrf : IsFunction r := by
    refine ⟨fun z hz ↦ ?_, fun a b c hb hc ↦ (hval hb).2.trans (hval hc).2.symm⟩
    obtain ⟨β, -, rfl⟩ := (hrm z).mp hz
    exact ⟨_, _, rfl⟩
  have hPc := lower_countable hα hr hrf
  by_cases hd : ∀ x ∈ binSeqsIn M, Below M α r x →
      ∃ a ∈ binSeqsIn M, Guess M D e α r a ∧ ((∀ z ∈ a, z ∈ x) ∨ ∀ z ∈ x, z ∈ a)
  · let E := ZFSet.sep (fun y ↦ ∃ a ∈ binSeqsIn M, Guess M D e α r a ∧ ∀ z ∈ a, z ∈ y) P
    have hE : E ∈ M := sep_mem_of_definable (((DefinablePred.bex_const ht hB
      ((guess_def hD he 1 2 0).and (DefinablePred.ball ht 0
        (DefinablePred.mem hn 0 4)))).spec ha).spec hr |>.of_iff fun _ _ ↦ Iff.rfl) hP
    obtain ⟨w, hw, hwb, hwn, hws⟩ := exists_limit_branch hα hl hP hPc
      (fun β hβ ↦ ⟨ht hB (hf β hβ).1, (hf β hβ).2⟩) hPm hE ZFSet.sep_subset (fun x hx ↦ by
        obtain ⟨hxb, hx'⟩ := ZFSet.mem_sep.mp hx
        obtain ⟨a, hab, hg, h | h⟩ := hd x hxb hx'
        · exact ⟨x, ZFSet.mem_sep.mpr ⟨hx, a, hab, hg, h⟩, fun _ h ↦ h⟩
        exact ⟨a, ZFSet.mem_sep.mpr ⟨ZFSet.mem_sep.mpr ⟨hab, hg.1⟩, a, hab, hg,
          fun _ h ↦ h⟩, fun z hz ↦ h z hz⟩)
    refine ⟨w, mem_binSeqsIn.mpr ⟨hw, α, hα, hwb⟩, hwb, fun β _ v _ hv ↦ ?_,
      fun _ _ x hx hxb hxw ↦ ?_⟩
    · obtain ⟨hβ, rfl⟩ := hval hv
      exact hwn β hβ
    obtain ⟨d, hd, hdx⟩ := hws x (ht hB hx) hxb hxw
    obtain ⟨-, a, hab, hg, h⟩ := ZFSet.mem_sep.mp hd
    exact ⟨a, hab, hg, fun z hz ↦ hdx (h z hz)⟩
  obtain ⟨w, hw, hwb, hwn, -⟩ := exists_limit_branch hα hl hP hPc
    (fun β hβ ↦ ⟨ht hB (hf β hβ).1, (hf β hβ).2⟩) hPm hP (fun _ h ↦ h)
      fun x hx ↦ ⟨x, hx, fun _ h ↦ h⟩
  refine ⟨w, mem_binSeqsIn.mpr ⟨hw, α, hα, hwb⟩, hwb, fun β _ v _ hv ↦ ?_,
    fun _ h ↦ (hd h).elim⟩
  obtain ⟨hβ, rfl⟩ := hval hv
  exact hwn β hβ

private theorem good_congr {r r' : ZFSet.{u}}
    (h : ∀ β ∈ α, ∀ v, ZFSet.pair β v ∈ r ↔ ZFSet.pair β v ∈ r') (hg : Good M D e α r w) :
    Good M D e α r' w := by
  have hb : Below M α r = Below M α r' := by
    funext x
    refine propext (exists_congr fun β ↦ and_congr_right fun hβ ↦ exists_congr fun v ↦
      and_congr_right fun _ ↦ and_congr_left fun _ ↦ h β hβ v)
  obtain ⟨h₁, h₂, h₃⟩ := hg
  unfold Guess at h₃
  rw [hb] at h₃
  exact ⟨h₁, fun β hβ v hv hr ↦ h₂ β hβ v hv ((h β hβ v).mpr hr), h₃⟩

private theorem exists_good_sequence (hD : D ∈ M) (he : e ∈ M) :
    ∃ f : ZFSet.{u} → ZFSet.{u}, ∃ r ∈ M,
      (∀ p, p ∈ r ↔ ∃ β ∈ aleph1In M, p = ZFSet.pair β (f β)) ∧
      ∀ α ∈ aleph1In M, f α ∈ binSeqsIn M ∧ Good M D e α r (f α) := by
  have ht := TransitiveModel.trans (M := M)
  have hB := binSeqsIn_mem (M := M)
  have h1 := aleph1In_mem (M := M)
  have ho := isOrdinal_aleph1In (M := M)
  let K (α r w : ZFSet.{u}) : Prop := w ∈ binSeqsIn M ∧ Good M D e α r w
  have hK : Definable3 M K := ((DefinablePred.mem_const hB 2).and (good_def hD he)).of_iff
    fun _ _ ↦ Iff.rfl
  obtain ⟨E, hEd, hEg, hEf, hEt⟩ := exists_definable_pair_selector h1
    (powersetIn_mem (prod_mem h1 hB)) hB hK
  classical
  let S (α r : ZFSet.{u}) : ZFSet.{u} := if h : ∃ z ∈ M, E α r z then h.choose else ∅
  have hS {α r} (h : ∃ z ∈ M, E α r z) : E α r (S α r) := by
    simp only [S, dite_eq_left h]
    exact h.choose_spec.2
  have hSM : ∀ α ∈ M, ∀ r ∈ M, S α r ∈ M := by
    intro α _ r _
    by_cases h : ∃ z ∈ M, E α r z
    · exact ht hB (hEg _ _ _ (hS h)).1
    · simp only [S, dite_eq_right h]
      exact empty_mem M
  have hSd : Definable3 M (fun α r y ↦ y = S α r) := by
    refine (DefinablePred.or hEd ((DefinablePred.ex (hEd.reindex
      (fun | 0 => 1 | 1 => 2 | _ => 0))).not.and
        (DefinablePred.eq_const (empty_mem M) 2))).of_iff fun ρ hρ ↦ ?_
    change (E (ρ 0) (ρ 1) (ρ 2) ∨ (¬ ∃ z ∈ M, E (ρ 0) (ρ 1) z) ∧ ρ 2 = ∅) ↔ ρ 2 = S (ρ 0) (ρ 1)
    by_cases h : ∃ z ∈ M, E (ρ 0) (ρ 1) z
    · refine ⟨?_, fun h' ↦ Or.inl (h' ▸ hS h)⟩
      rintro (h' | h')
      · exact hEf _ _ _ _ h' (hS h)
      exact (h'.1 h).elim
    have hz : S (ρ 0) (ρ 1) = ∅ := by simp only [S, dite_eq_right h]
    rw [hz]
    exact ⟨fun h' ↦ h'.elim (fun h' ↦ (h ⟨_, hρ 2, h'⟩).elim) (·.2), fun h' ↦ Or.inr ⟨h, h'⟩⟩
  have hG {α} (hα : α ∈ M) := wfRecGraph_mem hSM hSd hα
  have key (α) : α ∈ aleph1In M → wfRec S α ∈ binSeqsIn M ∧
      Good M D e α (wfRecGraph S α) (wfRec S α) := by
    induction α using ZFSet.inductionOn with
    | _ α ih =>
      intro hα
      have hs {β} (hβ : β ∈ α) := ih β hβ (ho.isTransitive.mem_trans hβ hα)
      have hP : wfRecGraph S α ∈ powersetIn M (ZFSet.prod (aleph1In M) (binSeqsIn M)) := by
        refine (mem_powersetIn (prod_mem h1 hB)).mpr ⟨hG (ht h1 hα), fun p hp ↦ ?_⟩
        obtain ⟨β, hβ, rfl⟩ := mem_wfRecGraph.mp hp
        exact ZFSet.pair_mem_prod.mpr ⟨ho.isTransitive.mem_trans hβ hα, (hs hβ).1⟩
      obtain ⟨w, hw, hg⟩ := exists_good (f := wfRec S) hD he hα (hG (ht h1 hα))
        (fun _ ↦ mem_wfRecGraph) fun β hβ ↦ ⟨(hs hβ).1, (hs hβ).2.1, fun γ hγ ↦
          (hs hβ).2.2.1 γ hγ _ (hs ((ho.mem hα).isTransitive.mem_trans hγ hβ)).1
            (mem_wfRecGraph.mpr ⟨γ, hγ, rfl⟩)⟩
      obtain ⟨z, hz, h⟩ := hEt α hα _ hP ⟨w, hw, hw, hg⟩
      rw [wfRec_eq]
      exact hEg _ _ _ (hS ⟨z, ht hB hz, h⟩)
  refine ⟨wfRec S, _, hG h1, fun _ ↦ mem_wfRecGraph, fun α hα ↦
    ⟨(key α hα).1, good_congr (fun β hβ v ↦ ?_) (key α hα).2⟩⟩
  rw [mem_wfRecGraph, mem_wfRecGraph]
  constructor <;> rintro ⟨γ, -, he⟩
  · exact ⟨γ, (ZFSet.pair_inj.mp he).1 ▸ ho.isTransitive.mem_trans hβ hα, he⟩
  exact ⟨γ, (ZFSet.pair_inj.mp he).1 ▸ hβ, he⟩

/-- The five clauses of a normal binary tree which do not mention antichains. -/
@[expose] def NormalTree (o T : ZFSet.{u}) : Prop :=
  (∀ t ∈ T, ∃ α ∈ o, Bin α t) ∧ T ≠ ∅ ∧ (∀ t ∈ T, ∀ β ∈ dom t, restrictBin t β ∈ T) ∧
  (∀ t ∈ T, ∀ b ∈ zfNat.{u} 2, insert (ZFSet.pair (dom t) b) t ∈ T) ∧
  (∀ t ∈ T, ∀ β ∈ o, dom t ⊆ β → ∃ s ∈ T, dom s = β ∧ t ⊆ s)

/-- A binary Souslin tree is a normal tree without uncountable antichains. -/
theorem isBinarySouslinTreeIn_iff {T : ZFSet.{u}} : IsBinarySouslinTreeIn M T ↔
    NormalTree (aleph1In M) T ∧
      ∀ A ∈ M, A ⊆ T → (∀ s ∈ A, ∀ t ∈ A, s ≠ t → ¬ s ⊆ t) → IsCountableIn M A :=
  ⟨fun ⟨h₁, h₂, h₃, h₄, h₅, h₆⟩ ↦ ⟨⟨h₁, h₂, h₃, h₄, h₅⟩, h₆⟩,
    fun ⟨⟨h₁, h₂, h₃, h₄, h₅⟩, h₆⟩ ↦ ⟨h₁, h₂, h₃, h₄, h₅, h₆⟩⟩

/-- **Diamond gives a Souslin tree closed under merging**: a sequence covered by two
nodes of its own level is a node. -/
theorem diamondIn_exists_merging_souslin (h : DiamondIn M) :
    ∃ W ∈ M, IsBinarySouslinTreeIn M W ∧ ∀ α ∈ aleph1In M, ∀ x ∈ W, ∀ y ∈ W, ∀ z ∈ M,
      Bin α x → Bin α y → Bin α z → z ⊆ x ∪ y → z ∈ W := by
  have ht := TransitiveModel.trans (M := M)
  have hn := TransitiveModel.nonempty (M := M)
  have hB := binSeqsIn_mem (M := M)
  have h1 := aleph1In_mem (M := M)
  have ho := isOrdinal_aleph1In (M := M)
  obtain ⟨e, he, hei⟩ := hasInjectionIn_binSeqsIn_aleph1 (diamondIn_implies_chIn h)
  obtain ⟨D, hD, hDf, -, hDs⟩ := h
  obtain ⟨f, r, hr, hrm, hf⟩ := exists_good_sequence hD he
  let W := lower M (aleph1In M) r
  have hW : W ∈ M := lower_mem h1 hr
  have hfB {β} (hβ : β ∈ aleph1In M) : Bin β (f β) := (hf β hβ).2.1
  have hrf {β v} (h : ZFSet.pair β v ∈ r) : v = f β := by
    obtain ⟨γ, -, he⟩ := (hrm _).mp h
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    rfl
  have hfr {β} (hβ : β ∈ aleph1In M) : ZFSet.pair β (f β) ∈ r := (hrm _).mpr ⟨β, hβ, rfl⟩
  have hrF : IsFunction r := by
    refine ⟨fun z hz ↦ ?_, fun a b c hb hc ↦ (hrf hb).trans (hrf hc).symm⟩
    obtain ⟨β, -, rfl⟩ := (hrm z).mp hz
    exact ⟨_, _, rfl⟩
  have hfn {β γ} (hγ : γ ∈ aleph1In M) (hβ : β ∈ aleph1In M) (h : β ⊆ γ) :
      Near (f β) (f γ) := by
    rcases (ho.mem hβ).mem_trichotomous (ho.mem hγ) with h' | rfl | h'
    · exact (hf γ hγ).2.2.1 β h' _ (hf β hβ).1 (hfr hβ)
    · exact near_of_subset fun _ h ↦ h
    exact (ZFSet.mem_irrefl _ (h h')).elim
  have hlow {α} (hα : α ⊆ aleph1In M) (x) :
      Below M α r x ↔ ∃ β ∈ α, Bin β x ∧ Near x (f β) := by
    constructor
    · rintro ⟨β, hβ, v, -, hv, hx, h⟩
      exact ⟨β, hβ, hx, hrf hv ▸ h⟩
    exact fun ⟨β, hβ, hx, h⟩ ↦ ⟨β, hβ, _, (hf β (hα hβ)).1, hfr (hα hβ), hx, h⟩
  have hWm (x) : x ∈ W ↔ x ∈ M ∧ ∃ β ∈ aleph1In M, Bin β x ∧ Near x (f β) := by
    refine ZFSet.mem_sep.trans ?_
    rw [hlow (fun _ h ↦ h), mem_binSeqsIn]
    exact ⟨fun h ↦ ⟨h.1.1, h.2⟩, fun ⟨hx, β, hβ, hb, h⟩ ↦ ⟨⟨hx, β, hβ, hb⟩, β, hβ, hb, h⟩⟩
  have hWl {α x} (hx : x ∈ W) (hb : Bin α x) : α ∈ aleph1In M ∧ Near x (f α) := by
    obtain ⟨-, β, hβ, hb', h⟩ := (hWm x).mp hx
    obtain rfl := hb.dom_eq.symm.trans hb'.dom_eq
    exact ⟨hβ, h⟩
  have hWB : W ⊆ binSeqsIn M := ZFSet.sep_subset
  have hcut {α β x} (hx : x ∈ W) (hb : Bin α x) (h : β ⊆ α) (hβ : β ∈ aleph1In M) :
      restrictBin x β ∈ W ∧ Bin β (restrictBin x β) := by
    obtain ⟨hα, hxn⟩ := hWl hx hb
    have hb' : Bin β (restrictBin x β) := restrictBin_isFunc h hb
    exact ⟨(hWm _).mpr ⟨restrictBin_mem (ht hW hx) (ht h1 hβ), β, hβ, hb',
      near_left hb' (hfB hβ) (hfB hα) (fun _ h ↦ h) (hxn.mono (restrictBin_subset _ _))
        (hfn hα hβ h)⟩, hb'⟩
  have hle {α} (hα : α ∈ aleph1In M) :
      ZFSet.sep (fun t ↦ dom t ∈ α) W = lower M α r := by
    ext t
    refine ZFSet.mem_sep.trans (Iff.trans ?_ ZFSet.mem_sep.symm)
    rw [hlow (ho.isTransitive _ hα)]
    constructor
    · rintro ⟨htW, hd⟩
      obtain ⟨-, β, hβ, hb, h⟩ := (hWm t).mp htW
      exact ⟨hWB htW, β, hb.dom_eq ▸ hd, hb, h⟩
    rintro ⟨htB, β, hβ, hb, h⟩
    exact ⟨(hWm t).mpr ⟨ht hB htB, β, ho.isTransitive.mem_trans hβ hα, hb, h⟩,
      hb.dom_eq.symm ▸ hβ⟩
  have hlc {α} (hα : α ∈ aleph1In M) : IsCountableIn M (ZFSet.sep (fun t ↦ dom t ∈ α) W) :=
    hle hα ▸ lower_countable hα hr hrF
  have hz : (∅ : ZFSet.{u}) ∈ aleph1In M := omega_subset_aleph1In ZFSet.omega_zero
  refine ⟨W, hW, isBinarySouslinTreeIn_iff.mpr ⟨⟨fun t htW ↦ ?_, fun h ↦ ?_,
    fun t htW β hβ ↦ ?_, fun t htW b hb ↦ ?_, fun t htW β hβ h ↦ ?_⟩,
    fun A hA hAW hAa ↦ ?_⟩, fun α hα x hx y hy z hz hxb hyb hzb h ↦ ?_⟩
  · obtain ⟨-, β, hβ, hb, -⟩ := (hWm t).mp htW
    exact ⟨β, hβ, hb⟩
  · exact (ZFSet.eq_empty _).mp h (f ∅) ((hWm _).mpr ⟨ht hB (hf _ hz).1, _, hz, hfB hz,
      near_of_subset fun _ h ↦ h⟩)
  · obtain ⟨-, α, hα, hb, -⟩ := (hWm t).mp htW
    rw [hb.dom_eq] at hβ
    exact (hcut htW hb ((ho.mem hα).isTransitive _ hβ) (ho.isTransitive.mem_trans hβ hα)).1
  · obtain ⟨htM, α, hα, hb', h⟩ := (hWm t).mp htW
    rw [hb'.dom_eq]
    have hs := isLimitOrdinal_aleph1In.2.2 α hα
    refine (hWm _).mpr ⟨insert_mem (pair_mem (ht h1 hα) (ht two_mem hb)) htM, _, hs,
      insert_bin_isFunc (ho.mem hα) hb' hb, ?_⟩
    refine ((Set.finite_singleton (ZFSet.pair α b)).union
      (h.trans (hfn hs hα fun _ h ↦ ZFSet.mem_insert_of_mem _ h))).subset ?_
    exact fun z hz ↦ (ZFSet.mem_insert_iff.mp hz.1).imp id (⟨·, hz.2⟩)
  · obtain ⟨htM, α, hα, hb, hn⟩ := (hWm t).mp htW
    rw [hb.dom_eq] at h
    have hs := splice_bin hb (hfB hβ) h
    exact ⟨_, (hWm _).mpr ⟨splice_mem htM (ht hB (hf β hβ).1) (ht h1 hα), β, hβ, hs,
      (hn.trans (hfn hβ hα h)).union (near_of_subset fun _ h ↦ h) splice_subset⟩,
      hs.dom_eq, subset_splice⟩
  · obtain ⟨A', hA', hAA', hm⟩ := exists_maxAntichain_extending hW hWB he hei hA hAW hAa
    obtain ⟨hC, hCc⟩ := exists_sealing_club hW hWB (fun _ ↦ hlc) he hei hA' hm
    let X := ZFSet.sep (fun ξ ↦ ∃ a ∈ A', ZFSet.pair a ξ ∈ e) (aleph1In M)
    have hX : X ∈ M := sep_mem_of_definable ((DefinablePred.bex_const ht hA'
      (Delta0Pred.pair_mem_const ht hn he 0 1).toDefinable).of_iff fun _ _ ↦ Iff.rfl) h1
    obtain ⟨α, hαS, hαC⟩ := (hDs X ((mem_powersetIn h1).mpr ⟨hX, ZFSet.sep_subset⟩)).2 _ hC hCc
    have hDα : apply D α = X ∩ α := (ZFSet.mem_sep.mp hαS).2
    obtain ⟨hα, hl, hcl, hac⟩ := ZFSet.mem_sep.mp hαC
    have hαs := ho.isTransitive _ hα
    have hg (a) : Guess M D e α r a ↔ a ∈ A' ∧ dom a ∈ α := by
      constructor
      · rintro ⟨hb, ξ, hξ, haξ, s, -, hs, hξs⟩
        obtain ⟨β, hβ, hb, -⟩ := (hlow hαs a).mp hb
        rw [← apply_eq_of_mem (isFunction_of_isFunc hDf) hs, hDα] at hξs
        obtain ⟨-, a', ha', h'⟩ := ZFSet.mem_sep.mp (ZFSet.mem_inter.mp hξs).1
        have haB := (ZFSet.pair_mem_prod.mp (hei.1.1 haξ)).1
        obtain rfl := hei.2 a haB a' (hWB (hm.1 ha')) ξ hξ haξ h'
        exact ⟨ha', hb.dom_eq.symm ▸ hβ⟩
      rintro ⟨haA, hd⟩
      have haW := hm.1 haA
      have haB := hWB haW
      obtain ⟨-, β, -, hb, hbn⟩ := (hWm a).mp haW
      have hp : ZFSet.pair a (apply e a) ∈ e :=
        pair_apply_mem (isFunction_of_isFunc hei.1) ((dom_eq_of_isFunc hei.1).symm ▸ haB)
      have hv := apply_mem_codomain hei.1 haB
      refine ⟨(hlow hαs a).mpr ⟨β, hb.dom_eq ▸ hd, hb, hbn⟩, _, hv, hp, _,
        apply_mem_codomain hDf hα, pair_apply_mem (isFunction_of_isFunc hDf)
          ((dom_eq_of_isFunc hDf).symm ▸ hα), ?_⟩
      rw [hDα]
      exact ZFSet.mem_inter.mpr ⟨ZFSet.mem_sep.mpr ⟨hv, a, haA, hp⟩, hcl a haW hd⟩
    have hseal := (hf α hα).2.2.2 hl fun x _ hx ↦ by
      obtain ⟨β, hβ, hb, hx⟩ := (hlow hαs x).mp hx
      have hxW := (hWm x).mpr ⟨ht hB ‹_›, β, hαs hβ, hb, hx⟩
      obtain ⟨a, ha, hd, h⟩ := hac x hxW (hb.dom_eq.symm ▸ hβ)
      exact ⟨a, hWB (hm.1 ha), (hg a).mpr ⟨ha, hd⟩, h.imp (fun h _ hz ↦ h hz) fun h _ hz ↦ h hz⟩
    have hsub : A ⊆ ZFSet.sep (fun t ↦ dom t ∈ α) W := by
      intro x hx
      refine ZFSet.mem_sep.mpr ⟨hAW hx, ?_⟩
      by_contra hd
      obtain ⟨-, β, hβ, hb, -⟩ := (hWm x).mp (hAW hx)
      rw [hb.dom_eq] at hd
      have hαβ : α ⊆ β := by
        rcases (ho.mem hα).mem_trichotomous (ho.mem hβ) with h | rfl | h
        · exact (ho.mem hβ).isTransitive _ h
        · exact fun _ h ↦ h
        exact (hd h).elim
      obtain ⟨hxW, hxb⟩ := hcut (hAW hx) hb hαβ hα
      obtain ⟨a, -, ha, hax⟩ := hseal _ (hWB hxW) hxb (hWl hxW hxb).2
      obtain ⟨haA, hda⟩ := (hg a).mp ha
      refine hm.2.1 a haA x (hAA' hx) (fun h ↦ hd ?_) fun z hz ↦ restrictBin_subset _ _ (hax z hz)
      rw [← hb.dom_eq, ← h]
      exact hda
    exact isCountableIn_of_subset hA (hle hα ▸ lower_mem (ht h1 hα) hr) hsub (hlc hα)
  exact (hWm z).mpr ⟨hz, α, hα, hzb, (hWl hx hxb).2.union (hWl hy hyb).2 h⟩

end TopologyByExample.Forcing.SouslinPair
