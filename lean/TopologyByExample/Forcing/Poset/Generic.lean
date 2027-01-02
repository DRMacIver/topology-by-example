/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Model.Separation
public import TopologyByExample.Forcing.Poset.Basic

/-!
# Generic filters

Filters on a forcing poset and generic filters over a transitive model. By the Rasiowa–Sikorski
lemma every condition belongs to a generic filter if the model is countable.

This file was written by Gemini (Google's AI model) working under the direction of David R. MacIver.
Codex (OpenAI's AI model) added `IsGeneric.exists_forall_below` under the direction of
Vinicius de Oliveira Rodrigues.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

variable {M : Set ZFSet.{u}} [TransitiveZF M]

/-- A filter on a forcing poset `poset` (with `p ≤ q` meaning `p` is stronger than `q`). -/
structure IsFilter (poset : ForcingPoset M) (G : Set ZFSet.{u}) : Prop where
  /-- Every element of `G` is a condition in `P`. -/
  subset : G ⊆ (poset.P : Set ZFSet.{u})
  /-- The weakest condition `1` belongs to `G`. -/
  one_mem : poset.one ∈ G
  /-- Upward closure: weaker conditions than an element of `G` lie in `G`. -/
  upward : ∀ ⦃p q⦄, p ∈ G → q ∈ poset.P → poset.Le p q → q ∈ G
  /-- Downward directedness: any two elements of `G` have a common extension in `G`. -/
  directed : ∀ ⦃p q⦄, p ∈ G → q ∈ G → ∃ r ∈ G, poset.Le r p ∧ poset.Le r q

/-- An `M`-generic filter on `poset` is a filter meeting every dense set `D ∈ M`. -/
structure IsGeneric (poset : ForcingPoset M) (G : Set ZFSet.{u}) : Prop
    extends IsFilter poset G where
  /-- `G` intersects every dense set belonging to `M`. -/
  meets_dense : ∀ D ∈ M, poset.IsDense D → ∃ p ∈ G, p ∈ D

namespace IsFilter

variable {poset : ForcingPoset M} {G : Set ZFSet.{u}}

/-- Elements of a filter are pairwise compatible. -/
theorem compat (hG : IsFilter poset G) {p q : ZFSet.{u}} (hp : p ∈ G) (hq : q ∈ G) :
    poset.Compat p q :=
  let ⟨r, hr, hrp, hrq⟩ := hG.directed hp hq
  ⟨r, hG.subset hr, hrp, hrq⟩

end IsFilter

namespace IsGeneric

variable {poset : ForcingPoset M} {G : Set ZFSet.{u}}

/-- If `G` is `M`-generic, `p ∈ G`, and `D ∈ M` is dense below `p`, then `G` contains an element
of `D` stronger than `p`. -/
theorem meets_denseBelow (hG : IsGeneric poset G) {p D : ZFSet.{u}} (hp : p ∈ G) (hDM : D ∈ M)
    (hD : poset.IsDenseBelow p D) : ∃ q ∈ G, q ∈ D ∧ poset.Le q p := by
  have hpM : p ∈ M := TransitiveModel.trans poset.P_mem (hG.subset hp)
  -- Consider `D' = { r ∈ P | (r ∈ D ∧ r ≤ p) ∨ r ⊥ p } ∈ M`.
  let Ppred : ZFSet.{u} → Prop := fun r => (r ∈ D ∧ poset.Le r p) ∨ poset.Incompat r p
  have hPdef : Definable1 M Ppred := by
    have h1 : Delta0Pred M (fun ρ => ρ 0 ∈ D ∧ poset.Le (ρ 0) p) :=
      (Delta0Pred.mem_const hDM 0).and ((poset.delta0_le 1 0).spec hpM)
    have h2 : Delta0Pred M (fun ρ => poset.Incompat (ρ 0) p) :=
      (poset.delta0_incompat 1 0).spec hpM
    exact (h1.or h2).toDefinable
  let D' := ZFSet.sep Ppred poset.P
  have hD'M : D' ∈ M := TransitiveModel.sep_mem_of_definable hPdef poset.P_mem
  have hD'_dense : poset.IsDense D' := by
    intro q hq
    by_cases hcomp : poset.Compat q p
    · obtain ⟨s, hs, hsq, hsp⟩ := hcomp
      obtain ⟨r, hrD, hrs⟩ := hD s hs hsp
      have hrP : r ∈ poset.P := hrs.mem_left
      refine ⟨r, ZFSet.mem_sep.mpr ⟨hrP, Or.inl ⟨hrD, hrs.trans hsp⟩⟩, hrs.trans hsq⟩
    · exact ⟨q, ZFSet.mem_sep.mpr ⟨hq, Or.inr hcomp⟩, poset.le_refl q hq⟩
  obtain ⟨r, hrG, hrD'⟩ := hG.meets_dense D' hD'M hD'_dense
  obtain ⟨_, ⟨hrD, hrp⟩ | hincomp⟩ := ZFSet.mem_sep.mp hrD'
  · exact ⟨r, hrG, hrD, hrp⟩
  · exact (hincomp (hG.toIsFilter.compat hrG hp)).elim

/-- A definable-subset variant of `meets_denseBelow`: if `Q` is definable in `M`, `p ∈ G`,
and `{q ∈ P | Q q}` is dense below `p`, then some `q ∈ G` satisfies `Q q ∧ q ≤ p`. -/
theorem meets_definable_denseBelow (hG : IsGeneric poset G) {p : ZFSet.{u}} (hp : p ∈ G)
    {Q : ZFSet.{u} → Prop} (hQ : Definable1 M Q)
    (hdense : ∀ q ∈ poset.P, poset.Le q p → ∃ r ∈ poset.P, poset.Le r q ∧ Q r) :
    ∃ q ∈ G, Q q ∧ poset.Le q p := by
  let D := ZFSet.sep Q poset.P
  have hDM : D ∈ M := TransitiveModel.sep_mem_of_definable hQ poset.P_mem
  have hD : poset.IsDenseBelow p D := by
    intro q hq hqp
    obtain ⟨r, hrP, hrq, hQr⟩ := hdense q hq hqp
    exact ⟨r, ZFSet.mem_sep.mpr ⟨hrP, hQr⟩, hrq⟩
  obtain ⟨q, hqG, hqD, hqp⟩ := hG.meets_denseBelow hp hDM hD
  exact ⟨q, hqG, (ZFSet.mem_sep.mp hqD).2, hqp⟩

/-- Below every member of a generic filter there is a member which satisfies a definable property
`Q`, or no stronger condition of which satisfies `Q`. -/
theorem exists_decides (hG : IsGeneric poset G) {p : ZFSet.{u}} (hp : p ∈ G)
    {Q : ZFSet.{u} → Prop} (hQ : Definable1 M Q) :
    ∃ q ∈ G, poset.Le q p ∧ (Q q ∨ ∀ r ∈ poset.P, poset.Le r q → ¬ Q r) := by
  obtain ⟨q, hq, h, hqp⟩ := hG.meets_definable_denseBelow hp
    (Q := fun q ↦ Q q ∨ ∀ r ∈ poset.P, poset.Le r q → ¬ Q r)
    (hQ.or (DefinablePred.ball_const TransitiveModel.trans poset.P_mem
      ((poset.delta0_le 0 1).toDefinable.imp hQ.not))) fun q hq _ ↦ by
    by_cases h : ∃ r ∈ poset.P, poset.Le r q ∧ Q r
    · obtain ⟨r, hr, hrq, h⟩ := h
      exact ⟨r, hr, hrq, .inl h⟩
    · exact ⟨q, hq, .refl hq, .inr fun r hr hrq hQ ↦ h ⟨r, hr, hrq, hQ⟩⟩
  exact ⟨q, hq, hqp, h⟩

/-- A definable property of every member of a generic filter holds below one member. -/
theorem exists_forall_below (hG : IsGeneric poset G)
    {Q : ZFSet.{u} → Prop} (hd : Definable1 M Q) (h : ∀ q ∈ G, Q q) :
    ∃ r ∈ G, ∀ q ∈ poset.P, poset.Le q r → Q q := by
  obtain ⟨r, hr, -, hr'⟩ := hG.exists_decides (Q := fun p ↦ ¬Q p) hG.one_mem hd.not
  exact ⟨r, hr, fun q hq hqr ↦ Classical.byContradiction fun hn ↦
    hr'.resolve_left (fun hn' ↦ hn' (h r hr)) q hq hqr hn⟩

/-- A generic filter contains a condition with a definable property if every member of the filter
has an extension with this property. -/
theorem meets_of_refinements (hG : IsGeneric poset G) {F : ZFSet.{u} → Prop} (hF : Definable1 M F)
    (h : ∀ p ∈ G, ∃ q ∈ poset.P, poset.Le q p ∧ F q) : ∃ p ∈ G, F p := by
  obtain ⟨p, hp, -, hq⟩ := hG.exists_decides hG.one_mem hF
  obtain ⟨q, hq', hqp, hf⟩ := h p hp
  exact ⟨p, hp, hq.resolve_right fun h ↦ h q hq' hqp hf⟩

/-- A condition which is compatible with all members of a generic filter belongs to the filter. -/
theorem mem_of_compat (hG : IsGeneric poset G) {p : ZFSet.{u}} (hp : p ∈ poset.P)
    (h : ∀ q ∈ G, poset.Compat q p) : p ∈ G := by
  have hd : Definable1 M (fun q ↦ poset.Le q p) :=
    ((poset.delta0_le 1 0).spec (TransitiveModel.trans poset.P_mem hp)).toDefinable
  obtain ⟨q, hq, hqp⟩ := hG.meets_of_refinements hd h
  exact hG.upward hq hp hqp

/-- A generic filter is maximal among the filters. -/
theorem eq_of_subset_filter {H : Set ZFSet.{u}} (hG : IsGeneric poset G) (hH : IsFilter poset H)
    (h : G ⊆ H) : G = H :=
  h.antisymm fun _ hp ↦ hG.mem_of_compat (hH.subset hp) fun _ hq ↦ hH.compat (h hq) hp

end IsGeneric

/-- The ZFC set corresponding to a subset `G ⊆ poset.P`. -/
def genericSet (poset : ForcingPoset M) (G : Set ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (· ∈ G) poset.P

theorem mem_genericSet {poset : ForcingPoset M} {G : Set ZFSet.{u}} (hG : G ⊆ poset.P)
    {p : ZFSet.{u}} : p ∈ genericSet poset G ↔ p ∈ G := by
  unfold genericSet
  rw [ZFSet.mem_sep]
  exact ⟨And.right, fun hp => ⟨hG hp, hp⟩⟩

/-- Rasiowa–Sikorski over any externally countable transitive model of ZF.
The descending chain is constructed outside the model. -/
theorem exists_generic_of_countable (hM : M.Countable) (poset : ForcingPoset M)
    {p : ZFSet.{u}} (hp : p ∈ poset.P) :
    ∃ G : Set ZFSet.{u}, IsGeneric poset G ∧ p ∈ G := by
  have : Nonempty M := ⟨⟨∅, TransitiveModel.empty_mem M⟩⟩
  have : Countable M := hM.to_subtype
  obtain ⟨enum, henum⟩ := exists_surjective_nat M
  -- Build a descending chain meeting every dense set `enum n` in `M`.
  let step : ℕ → ZFSet.{u} → ZFSet.{u} := fun n q =>
    open Classical in
    if h : poset.IsDense (enum n).val ∧ q ∈ poset.P then
      Classical.choose (h.1 q h.2)
    else q
  let seq : ℕ → ZFSet.{u} := Nat.rec p step
  have hseqP : ∀ n, seq n ∈ poset.P := by
    intro n
    induction n with
    | zero => exact hp
    | succ n ih =>
      change step n (seq n) ∈ poset.P
      dsimp only [step]
      split_ifs with h
      · exact (Classical.choose_spec (h.1 (seq n) h.2)).2.mem_left
      · exact ih
  have hseq_le : ∀ n, poset.Le (seq (n + 1)) (seq n) := by
    intro n
    change poset.Le (step n (seq n)) (seq n)
    dsimp only [step]
    split_ifs with h
    · exact (Classical.choose_spec (h.1 (seq n) h.2)).2
    · exact poset.le_refl (seq n) (hseqP n)
  have hseq_mono : ∀ {m n}, m ≤ n → poset.Le (seq n) (seq m) := by
    intro m n hmn
    induction hmn with
    | refl => exact poset.le_refl (seq m) (hseqP m)
    | @step k _ ih => exact (hseq_le k).trans ih
  let G : Set ZFSet.{u} := { q | q ∈ poset.P ∧ ∃ n, poset.Le (seq n) q }
  refine ⟨G, ⟨⟨fun q hq => hq.1, ⟨poset.one_mem_P, 0, poset.le_one p hp⟩,
    fun q r ⟨_, n, hnq⟩ hrP hqr => ⟨hrP, n, hnq.trans hqr⟩,
    fun q₁ q₂ ⟨_, n₁, h₁⟩ ⟨_, n₂, h₂⟩ => ?_⟩, ?_⟩,
    ⟨hp, 0, poset.le_refl p hp⟩⟩
  · let n := max n₁ n₂
    refine ⟨seq n, ⟨hseqP n, n, poset.le_refl _ (hseqP n)⟩,
      (hseq_mono (le_max_left n₁ n₂)).trans h₁,
      (hseq_mono (le_max_right n₁ n₂)).trans h₂⟩
  · intro D hDM hDense
    obtain ⟨n, hn⟩ := henum ⟨D, hDM⟩
    have hval : (enum n).val = D := congrArg Subtype.val hn
    have hspec : poset.IsDense (enum n).val ∧ seq n ∈ poset.P := ⟨hval.symm ▸ hDense, hseqP n⟩
    have hmem : seq (n + 1) ∈ D := by
      have h1 : seq (n + 1) = Classical.choose (hspec.1 (seq n) hspec.2) := by
        change step n (seq n) = _
        dsimp only [step]
        split_ifs
        rfl
      rw [h1]
      exact hval ▸ (Classical.choose_spec (hspec.1 (seq n) hspec.2)).1
    exact ⟨seq (n + 1), ⟨hseqP (n + 1), n + 1, poset.le_refl _ (hseqP (n + 1))⟩, hmem⟩

/-- **Rasiowa–Sikorski Lemma:** for any countable transitive model `M : CTM`, forcing poset
`poset` in `M`, and condition `p ∈ poset.P`, there exists an `M`-generic filter `G` with `p ∈ G`. -/
theorem exists_generic (M : CTM.{u}) (poset : ForcingPoset M.carrier) {p : ZFSet.{u}}
    (hp : p ∈ poset.P) :
    ∃ G : Set ZFSet.{u}, IsGeneric poset G ∧ p ∈ G :=
  exists_generic_of_countable M.countable poset hp

end TopologyByExample.Forcing
