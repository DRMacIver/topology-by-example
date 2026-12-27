/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomSouslin.MeasureRep
public import TopologyByExample.Forcing.RandomSouslin.Unbounded
import TopologyByExample.Forcing.TreeIteration.SouslinPreserve
import TopologyByExample.Forcing.Examples.PFAImpliesOCA
import TopologyByExample.Forcing.Constructible.Condensation
import TopologyByExample.Forcing.PPoint.Recursion

/-!
# The order of a Souslin tree on countable ordinals

Choose a node of each countable height in a Souslin tree. The end-extension order of the chosen
nodes is a transitive relation on `ω₁`. The predecessors of a point are related to each other; every
unbounded set contains a related pair, and finite sequences of any length without related pairs.

If a ccc extension of a countable transitive model has a Souslin tree, then some condition forces
these properties for a relation decided by a set of the model.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

/-- The order properties of nodes of a Souslin tree, one at each countable height. -/
structure IsSouslinRelation (N : Set ZFSet.{u}) [TransitiveModel N]
    (R : ZFSet.{u} → ZFSet.{u} → Prop) : Prop where
  /-- Related ordinals increase. -/
  lt : ∀ a b, R a b → a ∈ b
  /-- The predecessors of an ordinal are linearly ordered. -/
  linear : ∀ a a' b, a ∈ a' → R a b → R a' b → R a a'
  /-- Every unbounded set contains two related ordinals. -/
  exists_rel : ∀ Y ∈ N, Y ⊆ aleph1In N → IsCofinalAleph1In N Y → ∃ a ∈ Y, ∃ b ∈ Y, R a b
  /-- Every unbounded set contains arbitrarily long finite sequences of unrelated ordinals. -/
  exists_seq : ∀ Y ∈ N, Y ⊆ aleph1In N → IsCofinalAleph1In N Y → ∀ m : ℕ, ∃ a : ℕ → ZFSet.{u},
    (∀ i < m, a i ∈ Y) ∧ ∀ i j, i < j → j < m → a i ∈ a j ∧ ¬ R (a i) (a j)

section Tree

variable {N : Set ZFSet.{u}} [TransitiveModel N] {S : ZFSet.{u}}

/-- The empty sequence is a node of every binary Souslin tree. -/
theorem IsBinarySouslinTreeIn.empty_mem (hT : IsBinarySouslinTreeIn N S) : ∅ ∈ S := by
  obtain ⟨t, ht⟩ := (ZFSet.eq_empty_or_nonempty S).resolve_left hT.2.1
  obtain ⟨α, hα, hf⟩ := hT.1 t ht
  have hd := dom_eq_of_isFunc hf
  by_cases h0 : ∅ ∈ α
  · have := hT.2.2.1 t ht ∅ (hd.symm ▸ h0)
    convert this
    ext p
    simp [ZFSet.mem_sep]
  · have : α = ∅ := by
      by_contra hne
      obtain ⟨x, hx⟩ := (ZFSet.eq_empty_or_nonempty α).resolve_left hne
      rcases ZFSet.isOrdinal_empty.mem_trichotomous (isOrdinal_aleph1In.mem hα) with h | h | h
      · exact h0 h
      · exact hne h.symm
      · exact ZFSet.notMem_empty _ h
    subst this
    have : t = ∅ := by
      ext p
      refine ⟨fun hp ↦ ?_, fun hp ↦ (ZFSet.notMem_empty _ hp).elim⟩
      obtain ⟨a, ha, -⟩ := ZFSet.mem_prod.mp (hf.1 hp)
      exact (ZFSet.notMem_empty _ ha).elim
    exact this ▸ ht

/-- Two nodes below a common node are ordered by their heights. -/
theorem IsBinarySouslinTreeIn.subset_of_subset (hT : IsBinarySouslinTreeIn N S)
    {x y z : ZFSet.{u}} (hx : x ∈ S) (hz : z ∈ S) (hxz : x ⊆ z) (hyz : y ⊆ z)
    (hd : dom x ⊆ dom y) : x ⊆ y := by
  obtain ⟨α, -, hf⟩ := hT.1 x hx
  obtain ⟨β, -, hg⟩ := hT.1 z hz
  intro p hp
  obtain ⟨a, _, b, _, rfl⟩ := ZFSet.mem_prod.mp (hf.1 hp)
  obtain ⟨b', hb'⟩ := mem_dom.mp (hd (mem_dom.mpr ⟨b, hp⟩))
  exact (isFunction_of_isFunc hg).2 _ _ _ (hxz hp) (hyz hb') ▸ hb'

/-- A Souslin tree gives a transitive Souslin relation on `ω₁`. -/
theorem IsBinarySouslinTreeIn.exists_relation (hS : S ∈ N) (hT : IsBinarySouslinTreeIn N S) :
    ∃ R ∈ N, R ⊆ ZFSet.prod (aleph1In N) (aleph1In N) ∧
      IsSouslinRelation N (fun a b ↦ ZFSet.pair a b ∈ R) ∧
        ∀ a b c, ZFSet.pair a b ∈ R → ZFSet.pair b c ∈ R → ZFSet.pair a c ∈ R := by
  have hW : aleph1In N ∈ N := aleph1In_mem
  have ho := isOrdinal_aleph1In (M := N)
  obtain ⟨t, ht, htf, hts⟩ := Singular.select_rel hW hS (R := fun α s ↦ dom s = α)
    (((pureDelta0_dom_eq 0 1).toDefinablePred.reindex (fun | 0 => 1 | _ => 0)).of_iff
      fun _ _ ↦ Iff.rfl) fun α hα ↦ by
      obtain ⟨s, hs, hd, -⟩ := hT.2.2.2.2.1 ∅ hT.empty_mem α hα fun x hx ↦ by
        obtain ⟨y, hy⟩ := mem_dom.mp hx
        exact (ZFSet.notMem_empty _ hy).elim
      exact ⟨s, hs, hd⟩
  have hti := isFunction_of_isFunc htf
  let n (α : ZFSet.{u}) := apply t α
  have hn (α : ZFSet.{u}) (hα : α ∈ aleph1In N) : ZFSet.pair α (n α) ∈ t :=
    pair_apply_mem hti ((dom_eq_of_isFunc htf).symm ▸ hα)
  have hnS (α : ZFSet.{u}) (hα : α ∈ aleph1In N) : n α ∈ S :=
    (ZFSet.pair_mem_prod.mp (htf.1 (hn α hα))).2
  have hnd (α : ZFSet.{u}) (hα : α ∈ aleph1In N) : dom (n α) = α := hts α _ (hn α hα)
  let Q (a b : ZFSet.{u}) := a ∈ b ∧ ∃ x ∈ S, ZFSet.pair a x ∈ t ∧ ∃ y ∈ S,
    ZFSet.pair b y ∈ t ∧ x ⊆ y
  have hQ : Definable2 N Q := by
    have h : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ρ 0 ∈ ρ 1 ∧ ∃ x ∈ ρ 2, ZFSet.pair (ρ 0) x ∈ ρ 3 ∧
        ∃ y ∈ ρ 2, ZFSet.pair (ρ 1) y ∈ ρ 3 ∧ x ⊆ y) :=
      (PureDelta0.mem 0 1).and (PureDelta0.bex 2 ((PureDelta0.pair_mem 1 0 4).and
        (PureDelta0.bex 3 ((PureDelta0.pair_mem 3 0 5).and (PureDelta0.subset 1 0)))))
    exact (h.toDefinable2 (M := N) [S, t] (by simp [hS, ht])).of_iff fun _ _ ↦ Iff.rfl
  have hR (a b : ZFSet.{u}) : ZFSet.pair a b ∈ ZFSet.pairSep Q (aleph1In N) (aleph1In N) ↔
      a ∈ aleph1In N ∧ b ∈ aleph1In N ∧ a ∈ b ∧ n a ⊆ n b := by
    rw [pair_mem_pairSep]
    refine and_congr_right fun ha ↦ and_congr_right fun hb ↦ and_congr_right fun _ ↦ ?_
    constructor
    · rintro ⟨x, -, hx, y, -, hy, h⟩
      rwa [← apply_eq_of_mem hti hx, ← apply_eq_of_mem hti hy] at h
    · exact fun h ↦ ⟨_, hnS a ha, hn a ha, _, hnS b hb, hn b hb, h⟩
  refine ⟨_, pairSep_mem hQ hW hW, fun p hp ↦ ?_, ⟨fun a b h ↦ ((hR a b).mp h).2.2.1,
    fun a a' b haa h h' ↦ ?_, fun Y hY hYs hYu ↦ ?_, fun Y hY hYs hYu ↦ ?_⟩, fun a b c h h' ↦ ?_⟩
  · obtain ⟨a, ha, b, hb, rfl, -⟩ := ZFSet.mem_pairSep.mp hp
    exact ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩
  · obtain ⟨ha, hb, -, h1⟩ := (hR _ _).mp h
    obtain ⟨ha', -, -, h2⟩ := (hR _ _).mp h'
    refine (hR _ _).mpr ⟨ha, ha', haa, hT.subset_of_subset (hnS a ha) (hnS b hb) h1 h2 ?_⟩
    rw [hnd a ha, hnd a' ha']
    exact (ho.mem ha').isTransitive _ haa
  · -- an unbounded set without related pairs gives an uncountable antichain
    by_contra hno
    push Not at hno
    let A := ZFSet.sep (fun s ↦ ∃ α ∈ Y, ZFSet.pair α s ∈ t) S
    have hA : A ∈ N := by
      have h : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ∃ α ∈ ρ 1, ZFSet.pair α (ρ 0) ∈ ρ 2) :=
        PureDelta0.bex 1 (PureDelta0.pair_mem 0 1 3)
      exact sep_mem_of_definable ((h.toDefinable1 (M := N) [Y, t] (by simp [hY, ht])).of_iff
        fun _ _ ↦ Iff.rfl) hS
    have hAn (s : ZFSet.{u}) (hs : s ∈ A) : ∃ α ∈ Y, s = n α := by
      obtain ⟨-, α, hα, h⟩ := ZFSet.mem_sep.mp hs
      exact ⟨α, hα, (apply_eq_of_mem hti h).symm⟩
    have hc : IsCountableIn N A := hT.2.2.2.2.2 A hA ZFSet.sep_subset fun x hx y hy hne hxy ↦ by
      obtain ⟨α, hα, rfl⟩ := hAn x hx
      obtain ⟨β, hβ, rfl⟩ := hAn y hy
      rcases (ho.mem (hYs hα)).mem_trichotomous (ho.mem (hYs hβ)) with h | h | h
      · exact hno α hα β hβ ((hR _ _).mpr ⟨hYs hα, hYs hβ, h, hxy⟩)
      · exact hne (h ▸ rfl)
      · obtain ⟨z, hz⟩ := mem_dom.mp (show β ∈ dom (n α) by rwa [hnd α (hYs hα)])
        have : β ∈ dom (n β) := mem_dom.mpr ⟨z, hxy hz⟩
        exact ZFSet.mem_irrefl _ (hnd β (hYs hβ) ▸ this)
    obtain ⟨δ, hδ, hb⟩ := exists_countable_bound hA hc (R := fun a α ↦ dom a = α)
      ((pureDelta0_dom_eq 0 1).toDefinablePred.of_iff fun _ _ ↦ Iff.rfl)
      fun a ha ↦ ⟨_, hT.isOrdinal_dom (ZFSet.sep_subset ha), rfl⟩
    obtain ⟨α, hα, hδα⟩ := hYu δ hδ
    obtain ⟨γ, hγ, h⟩ := hb (n α) (ZFSet.mem_sep.mpr ⟨hnS α (hYs hα), α, hα, hn α (hYs hα)⟩)
    rw [hnd α (hYs hα)] at h
    subst h
    exact ZFSet.mem_asymm hγ hδα
  · -- some node lies, with all its extensions, below unboundedly many chosen nodes
    let L (x : ZFSet.{u}) := ∃ γ ∈ aleph1In N, ∀ α ∈ Y, γ ∈ α →
      ∀ y ∈ S, ZFSet.pair α y ∈ t → ¬ x ⊆ y
    have hL : Definable1 N L := by
      have h : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ∃ γ ∈ ρ 1, ∀ α ∈ ρ 2, γ ∈ α → ∀ y ∈ ρ 3,
          ZFSet.pair α y ∈ ρ 4 → ¬ ρ 0 ⊆ y) :=
        PureDelta0.bex 1 (PureDelta0.ball 3 ((PureDelta0.mem 1 0).imp (PureDelta0.ball 5
          ((PureDelta0.pair_mem 1 0 7).imp (PureDelta0.subset 3 0).not))))
      exact (h.toDefinable1 (M := N) [aleph1In N, Y, S, t]
        (by simp [hW, hY, hS, ht])).of_iff fun _ _ ↦ Iff.rfl
    have hheavy : ∃ x ∈ S, ∀ y ∈ S, x ⊆ y → ¬ L y := by
      by_contra hno
      push Not at hno
      obtain ⟨γ, hγ, hlev⟩ := hT.exists_level hS hL (fun y _ z _ hyz ⟨γ, hγ, h⟩ ↦
        ⟨γ, hγ, fun α hα hγα w hw hαw hzw ↦ h α hα hγα w hw hαw fun _ hx ↦ hzw (hyz hx)⟩) hno
      let V := ZFSet.sep (fun s ↦ dom s = γ) S
      have hV : V ∈ N := sep_mem_of_definable
        (((pureDelta0_dom_eq 0 1).toDefinablePred.reindex (fun | 0 => 1 | _ => 0)).spec
          (trans hW hγ) |>.of_iff fun _ _ ↦ Iff.rfl) hS
      obtain ⟨δ, hδ, hb⟩ := exists_countable_bound hV (isCountableIn_treeLevel hS hT hγ)
        (R := fun x γ ↦ ∀ α ∈ Y, γ ∈ α → ∀ y ∈ S, ZFSet.pair α y ∈ t → ¬ x ⊆ y) (by
          have h : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ∀ α ∈ ρ 2, ρ 1 ∈ α → ∀ y ∈ ρ 3,
              ZFSet.pair α y ∈ ρ 4 → ¬ ρ 0 ⊆ y) :=
            PureDelta0.ball 2 ((PureDelta0.mem 2 0).imp (PureDelta0.ball 4
              ((PureDelta0.pair_mem 1 0 6).imp (PureDelta0.subset 2 0).not)))
          exact (h.toDefinable2 (M := N) [Y, S, t] (by simp [hY, hS, ht])).of_iff
            fun _ _ ↦ Iff.rfl) fun x hx ↦ by
          obtain ⟨hx, hd⟩ := ZFSet.mem_sep.mp hx
          exact hlev x hx (hd ▸ fun _ h ↦ h)
      obtain ⟨α, hα, hγδ⟩ := hYu (γ ∪ δ) (union_mem_of_isOrdinal ho hγ hδ)
      have hαo := ho.mem (hYs hα)
      have hγo := ho.mem hγ
      have hδo := ho.mem hδ
      have hsub : γ ∪ δ ⊆ α := hαo.isTransitive _ hγδ
      have hγα : γ ∈ α := by
        rcases hγo.mem_trichotomous hαo with h | h | h
        · exact h
        · exact (ZFSet.mem_irrefl _ (h ▸ ZFSet.mem_union.mpr (.inl (h.symm ▸ hγδ)))).elim
        · exact (ZFSet.mem_irrefl _ (hsub (ZFSet.mem_union.mpr (.inl h)))).elim
      have hr := hT.2.2.1 (n α) (hnS α (hYs hα)) γ (by rwa [hnd α (hYs hα)])
      set r := ZFSet.sep (fun p => ∃ η ∈ γ, ∃ b ∈ zfNat.{u} 2, p = ZFSet.pair η b) (n α) with hrd
      obtain ⟨β, hβ, hf⟩ := hT.1 _ (hnS α (hYs hα))
      have hβα : β = α := (dom_eq_of_isFunc hf).symm.trans (hnd α (hYs hα))
      have hdr : dom r = γ := by
        ext η
        rw [mem_dom]
        constructor
        · rintro ⟨b, hb⟩
          obtain ⟨-, η', hη', _, _, he⟩ := ZFSet.mem_sep.mp hb
          exact (ZFSet.pair_inj.mp he).1 ▸ hη'
        · intro hη
          obtain ⟨b, hb, -⟩ := hf.2 η (hβα.symm ▸ hαo.isTransitive _ hγα hη)
          exact ⟨b, ZFSet.mem_sep.mpr ⟨hb, η, hη, b, (ZFSet.pair_mem_prod.mp (hf.1 hb)).2, rfl⟩⟩
      obtain ⟨ε, hε, h⟩ := hb r (ZFSet.mem_sep.mpr ⟨hr, hdr⟩)
      exact h α hα (hsub (ZFSet.mem_union.mpr (.inr hε))) _ (hnS α (hYs hα)) (hn α (hYs hα))
        ZFSet.sep_subset
    obtain ⟨x, hx, hxh⟩ := hheavy
    have hh (y : ZFSet.{u}) (hy : y ∈ S) (hxy : x ⊆ y) (γ : ZFSet.{u}) (hγ : γ ∈ aleph1In N) :
        ∃ α ∈ Y, γ ∈ α ∧ y ⊆ n α := by
      have := hxh y hy hxy
      simp only [L] at this
      push Not at this
      obtain ⟨α, hα, hγα, z, -, hz, hyz⟩ := this γ hγ
      exact ⟨α, hα, hγα, by rwa [show n α = z from apply_eq_of_mem hti hz]⟩
    have key (m : ℕ) : ∀ y ∈ S, x ⊆ y → ∀ γ ∈ aleph1In N, ∃ a : ℕ → ZFSet.{u},
        (∀ i < m, a i ∈ Y ∧ γ ∈ a i ∧ y ⊆ n (a i)) ∧
          ∀ i j, i < j → j < m → a i ∈ a j ∧ ¬ n (a i) ⊆ n (a j) := by
      induction m with
      | zero => exact fun _ _ _ _ _ ↦ ⟨fun _ ↦ ∅, by simp, by simp⟩
      | succ m ih =>
        intro y hy hxy γ hγ
        have hy0 := hT.2.2.2.1 y hy _ (zfNat_mem_iff.mpr (by omega : 0 < 2))
        have hy1 := hT.2.2.2.1 y hy _ (zfNat_mem_iff.mpr (by omega : 1 < 2))
        have hsub (b : ZFSet.{u}) : y ⊆ insert (ZFSet.pair (dom y) b) y :=
          fun _ h ↦ ZFSet.mem_insert_of_mem _ h
        obtain ⟨α, hα, hγα, h0⟩ := hh _ hy0 (fun _ h ↦ hsub _ (hxy h)) γ hγ
        obtain ⟨a, ha, h⟩ := ih _ hy1 (fun _ h ↦ hsub _ (hxy h)) α (hYs hα)
        refine ⟨fun | 0 => α | i + 1 => a i, fun i hi ↦ ?_, fun i j hij hj ↦ ?_⟩
        · rcases i with _ | i
          · exact ⟨hα, hγα, fun _ h ↦ h0 (hsub _ h)⟩
          · obtain ⟨h1, h2, h3⟩ := ha i (by omega)
            exact ⟨h1, mem_aleph1In_trans (hYs h1) hγα h2, fun _ h ↦ h3 (hsub _ h)⟩
        · obtain ⟨j, rfl⟩ : ∃ k, j = k + 1 := ⟨j - 1, by omega⟩
          rcases i with _ | i
          · obtain ⟨h1, h2, h3⟩ := ha j (by omega)
            refine ⟨h2, fun h ↦ ?_⟩
            have e0 := h (h0 (ZFSet.mem_insert _ _))
            have e1 := h3 (ZFSet.mem_insert _ _)
            obtain ⟨_, -, hf⟩ := hT.1 _ (hnS _ (hYs h1))
            have := zfNat_injective ((isFunction_of_isFunc hf).2 _ _ _ e0 e1)
            omega
          · exact h i j (by omega) (by omega)
    intro m
    obtain ⟨a, ha, h⟩ := key m x hx (fun _ h ↦ h) _ omega_mem_aleph1In
    exact ⟨a, fun i hi ↦ (ha i hi).1, fun i j hij hj ↦ ⟨(h i j hij hj).1, fun h' ↦
      (h i j hij hj).2 ((hR _ _).mp h').2.2.2⟩⟩
  · obtain ⟨ha, -, h1, h2⟩ := (hR _ _).mp h
    obtain ⟨-, hc, h3, h4⟩ := (hR _ _).mp h'
    exact (hR _ _).mpr ⟨ha, hc, (ho.mem hc).isTransitive _ h3 h1, fun _ h ↦ h4 (h2 h)⟩

end Tree

/-! ### The forced relation -/

/-- The properties of a Souslin relation, for a model `T` and `W = ω₁`. -/
@[expose] def Special (T : Set ZFSet.{u}) (R W Fs w : ZFSet.{u}) : Prop :=
  (∀ b ∈ W, ∀ a ∈ W, ZFSet.pair a b ∈ R → a ∈ b ∧
    ∀ a' ∈ W, a ∈ a' → ZFSet.pair a' b ∈ R → ZFSet.pair a a' ∈ R) ∧
  ∀ Y ∈ T, Y ⊆ W → (∀ γ ∈ W, ∃ ξ ∈ Y, γ ∈ ξ) → (∃ a ∈ Y, ∃ b ∈ Y, ZFSet.pair a b ∈ R) ∧
    ∀ m ∈ w, ∃ s ∈ Fs, ∀ i ∈ m, ∃ a ∈ Y, ZFSet.pair i a ∈ s ∧ ∀ j ∈ m, i ∈ j →
      ∀ b ∈ Y, ZFSet.pair j b ∈ s → a ∈ b ∧ ¬ ZFSet.pair a b ∈ R

theorem pureFormula_special : PureFormula (fun T (ρ : ℕ → ZFSet.{u}) ↦
    Special T (ρ 0) (ρ 1) (ρ 2) (ρ 3)) := by
  have h1 : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ∀ b ∈ ρ 1, ∀ a ∈ ρ 1, ZFSet.pair a b ∈ ρ 0 →
      a ∈ b ∧ ∀ a' ∈ ρ 1, a ∈ a' → ZFSet.pair a' b ∈ ρ 0 → ZFSet.pair a a' ∈ ρ 0) :=
    PureDelta0.ball 1 (PureDelta0.ball 2 ((PureDelta0.pair_mem 0 1 2).imp
      ((PureDelta0.mem 0 1).and (PureDelta0.ball 3 ((PureDelta0.mem 1 0).imp
        ((PureDelta0.pair_mem 0 2 3).imp (PureDelta0.pair_mem 1 0 3)))))))
  have h2 : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ρ 0 ⊆ ρ 2 → (∀ γ ∈ ρ 2, ∃ ξ ∈ ρ 0, γ ∈ ξ) →
      (∃ a ∈ ρ 0, ∃ b ∈ ρ 0, ZFSet.pair a b ∈ ρ 1) ∧
      ∀ m ∈ ρ 4, ∃ s ∈ ρ 3, ∀ i ∈ m, ∃ a ∈ ρ 0, ZFSet.pair i a ∈ s ∧ ∀ j ∈ m, i ∈ j →
        ∀ b ∈ ρ 0, ZFSet.pair j b ∈ s → a ∈ b ∧ ¬ ZFSet.pair a b ∈ ρ 1) :=
    (PureDelta0.subset 0 2).imp ((PureDelta0.ball 2 (PureDelta0.bex 1 (PureDelta0.mem 1 0))).imp
      ((PureDelta0.bex 0 (PureDelta0.bex 1 (PureDelta0.pair_mem 1 0 3))).and
        (PureDelta0.ball 4 (PureDelta0.bex 4 (PureDelta0.ball 1 (PureDelta0.bex 3
          ((PureDelta0.pair_mem 1 0 2).and (PureDelta0.ball 3 ((PureDelta0.mem 2 0).imp
            (PureDelta0.ball 5 ((PureDelta0.pair_mem 1 0 4).imp ((PureDelta0.mem 2 0).and
              (PureDelta0.pair_mem 2 0 7).not))))))))))))
  exact h1.toPureFormula.and (PureFormula.all h2.toPureFormula)

theorem special_iff {N : Set ZFSet.{u}} [TransitiveModel N] {R : ZFSet.{u}}
    (hR : R ⊆ ZFSet.prod (aleph1In N) (aleph1In N)) :
    Special N R (aleph1In N) (finSeqs (aleph1In N)) ZFSet.omega ↔
      IsSouslinRelation N (fun a b ↦ ZFSet.pair a b ∈ R) := by
  have hm (a b : ZFSet.{u}) (h : ZFSet.pair a b ∈ R) := ZFSet.pair_mem_prod.mp (hR h)
  constructor
  · rintro ⟨h1, h2⟩
    refine ⟨fun a b h ↦ (h1 b (hm a b h).2 a (hm a b h).1 h).1,
      fun a a' b haa h h' ↦ (h1 b (hm a b h).2 a (hm a b h).1 h).2 a' (hm a' b h').1 haa h',
      fun Y hY hYs hYu ↦ (h2 Y hY hYs hYu).1, fun Y hY hYs hYu m ↦ ?_⟩
    obtain ⟨s, hs, h⟩ := (h2 Y hY hYs hYu).2 _ (zfNat_mem_omega m)
    have hex (i : ℕ) : ∃ a, i < m → a ∈ Y ∧ ZFSet.pair (zfNat i) a ∈ s ∧ ∀ j ∈ zfNat m,
        zfNat i ∈ j → ∀ b ∈ Y, ZFSet.pair j b ∈ s → a ∈ b ∧ ¬ ZFSet.pair a b ∈ R := by
      by_cases hi : i < m
      · obtain ⟨a, ha⟩ := h _ (zfNat_mem_iff.mpr hi)
        exact ⟨a, fun _ ↦ ha⟩
      · exact ⟨∅, fun h ↦ (hi h).elim⟩
    choose a ha using hex
    exact ⟨a, fun i hi ↦ (ha i hi).1, fun i j hij hj ↦ (ha i (by omega)).2.2 _
      (zfNat_mem_iff.mpr hj) (zfNat_mem_iff.mpr hij) _ (ha j hj).1
        (ha j hj).2.1⟩
  · intro h
    refine ⟨fun b _ a _ hab ↦ ⟨h.lt a b hab, fun a' _ haa h' ↦ h.linear a a' b haa hab h'⟩,
      fun Y hY hYs hYu ↦ ⟨h.exists_rel Y hY hYs hYu, fun m hm ↦ ?_⟩⟩
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
    obtain ⟨a, ha, h⟩ := h.exists_seq Y hY hYs hYu m
    obtain ⟨s, hs, hsa⟩ := exists_finSeq_isFunc m a fun i hi ↦ hYs (ha i hi)
    refine ⟨s, mem_finSeqs.mpr ⟨_, zfNat_mem_omega m, hs⟩, fun i hi ↦ ?_⟩
    obtain ⟨i, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive.mem_trans hi hm)
    have hi := zfNat_mem_iff.mp hi
    refine ⟨a i, ha i hi, hsa i hi, fun j hj hij b hb hjb ↦ ?_⟩
    obtain ⟨j, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive.mem_trans hj hm)
    have hj := zfNat_mem_iff.mp hj
    rw [← (isFunction_of_isFunc hs).2 _ _ _ (hsa j hj) hjb]
    exact h i j (zfNat_mem_iff.mp hij) hj

/-- The properties of a transitive Souslin relation, for a model `T` and `W = ω₁`. -/
private def SpecialT (T : Set ZFSet.{u}) (R W Fs w : ZFSet.{u}) : Prop :=
  Special T R W Fs w ∧ ∀ a ∈ W, ∀ b ∈ W, ∀ c ∈ W, ZFSet.pair a b ∈ R → ZFSet.pair b c ∈ R →
    ZFSet.pair a c ∈ R

private theorem pureFormula_specialT : PureFormula (fun T (ρ : ℕ → ZFSet.{u}) ↦
    SpecialT T (ρ 0) (ρ 1) (ρ 2) (ρ 3)) :=
  pureFormula_special.and (PureDelta0.ball 1 (PureDelta0.ball 2 (PureDelta0.ball 3
    ((PureDelta0.pair_mem 2 1 3).imp ((PureDelta0.pair_mem 1 0 3).imp
      (PureDelta0.pair_mem 2 0 3)))))).toPureFormula

/-- If a ccc extension has a Souslin tree, some condition forces a relation decided in the
model to be a transitive Souslin relation. -/
theorem exists_forced_transitive_relation (M : CTM.{u}) (P : ForcingPoset M.carrier)
    (hP : HasCCC M.carrier P) {G : Set ZFSet.{u}} (hG : IsGeneric P G)
    (h : ExistsBinarySouslinTreeIn (M.extend P hG).carrier) :
    ∃ p₀ ∈ P.P, ∃ E ∈ M.carrier, (∀ z, IsRegularSet P fun p ↦ ZFSet.pair p z ∈ E) ∧
      ∀ G' (hG' : IsGeneric P G'), p₀ ∈ G' →
        IsSouslinRelation (M.extend P hG').carrier
          (fun a b ↦ ∃ p ∈ G', ZFSet.pair p (ZFSet.pair a b) ∈ E) ∧
        ∀ a b c, (∃ p ∈ G', ZFSet.pair p (ZFSet.pair a b) ∈ E) →
          (∃ p ∈ G', ZFSet.pair p (ZFSet.pair b c) ∈ E) →
            ∃ p ∈ G', ZFSet.pair p (ZFSet.pair a c) ∈ E := by
  let W := aleph1In M.carrier
  have hW : W ∈ M.carrier := aleph1In_mem
  have hWW : ZFSet.prod W W ∈ M.carrier := prod_mem hW hW
  obtain ⟨S, hS, hT⟩ := h
  obtain ⟨R, hR, hRs, hRR, hRt⟩ := hT.exists_relation hS
  obtain ⟨σ, hσ, hσn, rfl⟩ := hR
  let Q (p z : ZFSet.{u}) := z ∈ ZFSet.prod W W ∧ ForcesMem P p (check P.one z) σ
  have hQ : Definable2 M.carrier Q :=
    (((definable3_forcesMem_check M P hWW).reindex
      (fun | 0 => 1 | 1 => 0 | n => n)).spec hσ).of_iff fun _ _ ↦ Iff.rfl
  have hE := pairSep_mem hQ P.P_mem hWW
  have hmem (p z : ZFSet.{u}) : ZFSet.pair p z ∈ ZFSet.pairSep Q P.P (ZFSet.prod W W) ↔
      z ∈ ZFSet.prod W W ∧ ForcesMem P p (check P.one z) σ := by
    rw [pair_mem_pairSep]
    exact ⟨fun h ↦ h.2.2, fun h ↦ ⟨h.2.1, h.1, h⟩⟩
  obtain ⟨φ, hφ⟩ := pureFormula_specialT.{u}
  let ρ : ℕ → ZFSet.{u} := fun
    | 0 => σ | 1 => check P.one W | 2 => check P.one (finSeqs W) | _ => check P.one ZFSet.omega
  have hρ : ∀ i, ρ i ∈ M.carrier := by
    rintro (_ | _ | _ | _)
    · exact hσ
    · exact check_mem P.one_mem hW
    · exact check_mem P.one_mem (finSeqs_mem_of_mem hW)
    · exact check_mem P.one_mem omega_mem
  have hρn : ∀ i, IsName P.P (ρ i) := by
    rintro (_ | _ | _ | _)
    · exact hσn
    all_goals exact isName_check P.one_mem_P _
  have hreal (G' : Set ZFSet.{u}) (hG' : IsGeneric P G') :
      Realize (M.extend P hG').carrier φ (val G' ∘ ρ) ↔
        SpecialT (M.extend P hG').carrier (val G' σ) W (finSeqs W) ZFSet.omega := by
    refine (hφ _ (M.extend P hG').model.trans _ fun i ↦ ⟨_, hρ i, hρn i, rfl⟩).trans ?_
    simp only [ρ, val_check hG'.one_mem]
  have hw := ccc_aleph1In_eq M P hP hG
  obtain ⟨p₀, hp₀G, hp₀⟩ := (truth_lemma hG φ hρ hρn).mp ((hreal G hG).mpr (by
    have := (special_iff hRs).mpr hRR
    rw [hw] at this
    exact ⟨this, fun a _ b _ c _ ↦ hRt a b c⟩))
  refine ⟨p₀, hG.subset hp₀G, _, hE, fun z ↦ ⟨?_, fun p q hqp h ↦ ?_, fun p hp h ↦ ?_⟩,
    fun G' hG' hp ↦ ?_⟩
  · by_cases hz : z ∈ ZFSet.prod W W
    · exact ((Delta0Pred.pair_mem_const trans nonempty hE 1 0).toDefinable.spec
        (trans hWW hz)).of_iff fun _ _ ↦ Iff.rfl
    · exact (DefinablePred.mem_const (empty_mem M.carrier) 0).of_iff fun ρ _ ↦
        ⟨fun h ↦ (ZFSet.notMem_empty _ h).elim, fun h ↦ (hz ((hmem _ _).mp h).1).elim⟩
  · obtain ⟨hz, h⟩ := (hmem p z).mp h
    exact (hmem q z).mpr ⟨hz, h.mono hqp⟩
  · obtain ⟨r, -, hr⟩ := h p (.refl hp)
    exact (hmem p z).mpr ⟨((hmem r z).mp hr).1, .of_dense hp fun q _ hqp ↦ by
      obtain ⟨r, hrq, hr⟩ := h q hqp
      exact ⟨r, hrq.mem_left, hrq, ((hmem r z).mp hr).2⟩⟩
  · obtain ⟨hS, hSt⟩ := (hreal G' hG').mp ((truth_lemma hG' φ hρ hρn).mpr ⟨p₀, hp, hp₀⟩)
    have hw := ccc_aleph1In_eq M P hP hG'
    -- only the pairs of countable ordinals matter
    let R := val G' σ ∩ ZFSet.prod W W
    have hS' : Special (M.extend P hG').carrier R W (finSeqs W) ZFSet.omega := by
      have hm {a b : ZFSet.{u}} (ha : a ∈ W) (hb : b ∈ W) :
          ZFSet.pair a b ∈ R ↔ ZFSet.pair a b ∈ val G' σ := by
        rw [ZFSet.mem_inter, and_iff_left (ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩)]
      refine ⟨fun b hb a ha h ↦ ?_, fun Y hY hYs hYu ↦ ?_⟩
      · obtain ⟨h1, h2⟩ := hS.1 b hb a ha ((hm ha hb).mp h)
        exact ⟨h1, fun a' ha' haa h' ↦ (hm ha ha').mpr (h2 a' ha' haa ((hm ha' hb).mp h'))⟩
      · obtain ⟨⟨a, ha, b, hb, h⟩, h2⟩ := hS.2 Y hY hYs hYu
        refine ⟨⟨a, ha, b, hb, (hm (hYs ha) (hYs hb)).mpr h⟩, fun m hm' ↦ ?_⟩
        obtain ⟨s, hs, h⟩ := h2 m hm'
        refine ⟨s, hs, fun i hi ↦ ?_⟩
        obtain ⟨a, ha, h3, h⟩ := h i hi
        exact ⟨a, ha, h3, fun j hj hij b hb hjb ↦ ⟨(h j hj hij b hb hjb).1, fun h' ↦
          (h j hj hij b hb hjb).2 ((hm (hYs ha) (hYs hb)).mp h')⟩⟩
    have hR' := (special_iff (N := (M.extend P hG').carrier) (R := R)
      (hw.symm ▸ fun _ h ↦ (ZFSet.mem_inter.mp h).2)).mp (by rwa [hw])
    have he : (fun a b ↦ ∃ p ∈ G', ZFSet.pair p (ZFSet.pair a b) ∈
        ZFSet.pairSep Q P.P (ZFSet.prod W W)) = fun a b ↦ ZFSet.pair a b ∈ R := by
      ext a b
      rw [ZFSet.mem_inter]
      by_cases hz : ZFSet.pair a b ∈ ZFSet.prod W W
      · have ht := truth_mem hG' (check_mem P.one_mem (trans hWW hz)) hσ
          (isName_check P.one_mem_P _) hσn
        rw [val_check hG'.one_mem] at ht
        rw [ht, and_iff_left hz]
        exact exists_congr fun p ↦ and_congr_right fun _ ↦ (hmem _ _).trans (and_iff_right hz)
      · exact ⟨fun ⟨p, _, h⟩ ↦ (hz ((hmem _ _).mp h).1).elim, fun h ↦ (hz h.2).elim⟩
    have he' (a b : ZFSet.{u}) : (∃ p ∈ G', ZFSet.pair p (ZFSet.pair a b) ∈
        ZFSet.pairSep Q P.P (ZFSet.prod W W)) ↔ ZFSet.pair a b ∈ R := iff_of_eq (congrFun₂ he a b)
    refine ⟨by rw [he]; exact hR', fun a b c h h' ↦ ?_⟩
    rw [he', ZFSet.mem_inter, ZFSet.pair_mem_prod] at h h' ⊢
    exact ⟨hSt a h.2.1 b h.2.2 c h'.2.2 h.1 h'.1, h.2.1, h'.2.2⟩

/-- If a ccc extension has a Souslin tree, some condition forces a relation decided in the model
to be a Souslin relation. -/
theorem exists_forced_relation (M : CTM.{u}) (P : ForcingPoset M.carrier)
    (hP : HasCCC M.carrier P) {G : Set ZFSet.{u}} (hG : IsGeneric P G)
    (h : ExistsBinarySouslinTreeIn (M.extend P hG).carrier) :
    ∃ p₀ ∈ P.P, ∃ E ∈ M.carrier, (∀ z, IsRegularSet P fun p ↦ ZFSet.pair p z ∈ E) ∧
      ∀ G' (hG' : IsGeneric P G'), p₀ ∈ G' →
        IsSouslinRelation (M.extend P hG').carrier
          (fun a b ↦ ∃ p ∈ G', ZFSet.pair p (ZFSet.pair a b) ∈ E) :=
  let ⟨p₀, hp₀, E, hE, hr, h⟩ := exists_forced_transitive_relation M P hP hG h
  ⟨p₀, hp₀, E, hE, hr, fun G' hG' hp ↦ (h G' hG' hp).1⟩

end TopologyByExample.Forcing
