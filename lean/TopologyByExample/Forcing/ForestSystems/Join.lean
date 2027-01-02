/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ForestSystems.FusionOperations
import TopologyByExample.Forcing.QSetIteration.SeparatingPoset

/-!
# Joining systems of nodes

Let finitely many systems be stronger than `p`, with incompatible roots above a node of `p`. If
these roots are so many that the norm at the node is large, then there is a system stronger than `p`
whose root is this node, and below which the given systems are predense. In this way conditions with
large norms are obtained from their parts.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.CompactLSpaces

open TransitiveModel PPointLimit CccPrecaliber FilterMiller

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {T R D p q r E E₀ E' a a₀ a' b e₀ ρ x y : ZFSet.{u}} {c h i j k l m n : ℕ}

/-- The set `D` is a countable set of elements of `T` which is closed downwards. -/
structure IsCone (V : Set ZFSet.{u}) [TransitiveModel V] (T R D : ZFSet.{u}) : Prop where
  mem : D ∈ V
  countable : IsCountableIn V D
  sub : D ⊆ T
  down : ∀ x ∈ D, ∀ y ∈ T, ZFSet.pair y x ∈ R → y ∈ D

/-- **Growing.** Above each node of a system there is a stronger system which has as its root this
node with a finite antichain `ρ` added, and in which the elements of `D` occur. -/
theorem exists_grow (hT : IsThinTree V T R) (hp : p ∈ conds V T R) (h₀ : Nd p i E₀ a₀)
    (hD : IsCone V T R D) (hpD : ∀ x, InDom p x → x ∈ D) (he : {x | x ∈ e₀}.Finite)
    (heD : e₀ ⊆ D) (hep : ∀ x ∈ e₀, ¬ InDom p x) (hρ : ρ ⊆ e₀)
    (hρa : ∀ x ∈ ρ, ∀ y ∈ ρ, ZFSet.pair x y ∈ R → x = y)
    (hρf : ∀ x ∈ a₀, ∀ y ∈ ρ, ZFSet.pair x y ∉ R) (hc : {x | x ∈ ρ}.encard ≤ c)
    (hn : NormFrom T R p c i) (k : ℕ) :
    ∃ q ∈ conds V T R, Below q p ∧ (∀ x, InDom q x ↔ x ∈ D) ∧ Nd q 0 (E₀ ∪ e₀) (a₀ ∪ ρ) ∧
      (∀ n l j, NormFrom T R p (n + c) l → (∀ j' ≥ j, l ≤ skip i k j') → NormFrom T R q n j) ∧
      (∀ j E' b, Nd q j E' b → ∃ E a, Nd p (skip i k j) E a ∧ Above E₀ a₀ E a ∧ E ⊆ E') ∧
      (ρ = ∅ → ∀ r, PartBelow p i E₀ a₀ r → Below q r) := by
  obtain ⟨hpV, hps⟩ := (mem_conds hT.mem).mp hp
  have hTV := hT.mem
  have hRV := hT.rel_mem
  let X := ZFSet.sep (fun x ↦ ¬ InDom p x) D
  have hDV := hD.mem
  have hX : X ∈ V := sep_mem_of_definable (P := fun x ↦ ¬ InDom p x)
    (DefinablePred.not (def_inDom (.const hpV) (.var 0))) hDV
  have hmX {x} : x ∈ X ↔ x ∈ D ∧ ¬ InDom p x := ZFSet.mem_sep
  have hXc : IsCountableIn V X := hasInjectionIn_trans hX hDV omega_mem
    (hasInjectionIn_of_subset hX fun x hx ↦ (hmX.mp hx).1) hD.countable
  have hfV {s : ZFSet.{u}} (hs : s ⊆ e₀) : s ∈ V :=
    ((mem_finSubsetsIn hTV).mp ((mem_fin hTV).mpr ⟨fun x hx ↦ hD.sub (heD (hs hx)),
      he.subset fun x hx ↦ hs hx⟩)).1
  obtain ⟨q, hq, e, hg, hf, h0, hex⟩ := exists_grown hTV hRV hpV hps h₀ hX hXc
    (fun x hx ↦ hD.sub (hmX.mp hx).1) (fun x hx ↦ (hmX.mp hx).2) (fun x hx y hy hxy ↦ by
      by_cases h : InDom p y
      exacts [.inl h, .inr (hmX.mpr ⟨hD.down x (hmX.mp hx).1 y hy hxy, h⟩)])
    (hfV fun _ h ↦ h) he (fun x hx ↦ hmX.mpr ⟨heD hx, hep x hx⟩) (hfV hρ) hρ hρa hρf k
  refine ⟨q, (mem_conds hTV).mpr ⟨hq, hg.isSys hps h₀ hf hc hn⟩, hg.below hps h₀ hf hc hn,
    fun x ↦ ?_, h0 ▸ hg.nd_root h₀ hps, fun n l j hn hj j' hj' E a h ↦
      hg.norm hps hf hc hn (hj j' hj') h, fun j E' b h ↦ ?_, ?_⟩
  · rw [hg.inDom_iff hps h₀ hf hc hn, hex, hmX]
    refine ⟨fun h ↦ h.elim (hpD x) And.left, fun h ↦ ?_⟩
    by_cases h' : InDom p x
    exacts [.inl h', .inr ⟨h, h'⟩]
  · obtain ⟨E, a, h₁, ha, -, rfl, -⟩ := hg.nd.mp h
    exact ⟨E, a, h₁, ha, fun x hx ↦ ZFSet.mem_union.mpr (.inl hx)⟩
  · rintro rfl r hr
    exact hg.below_of_partBelow hps h₀ hf hr

theorem norm_from_zero (hp : IsSys T R p) (i : ℕ) : NormFrom T R p 0 i := fun _ _ _ _ h ↦ hp.succ h

/-- The elements which occur in a system form a countable set closed downwards. -/
theorem isCone_dm (hT : T ∈ V) (hp : p ∈ conds V T R) : IsCone V T R (dm T p) := by
  obtain ⟨hpV, hps⟩ := (mem_conds hT).mp hp
  exact ⟨dm_mem hT hpV, isCountableIn_dm hT hpV hps, ZFSet.sep_subset, fun x hx y hy hxy ↦
    (mem_dm hps).mpr (hps.down ((mem_dm hps).mp hx) hy hxy)⟩

/-- The root of a system can be filled up, and all norms are kept. -/
theorem exists_fill (hT : IsThinTree V T R) (hp : p ∈ conds V T R) (h₀ : Nd p i E a)
    (hD : IsCone V T R D) (hpD : ∀ x, InDom p x → x ∈ D) (he : {x | x ∈ e₀}.Finite)
    (heD : e₀ ⊆ D) (hep : ∀ x ∈ e₀, ¬ InDom p x) (k : ℕ) :
    ∃ q ∈ conds V T R, Below q p ∧ (∀ x, InDom q x ↔ x ∈ D) ∧ Nd q 0 (E ∪ e₀) a ∧
      (∀ n l j, NormFrom T R p n l → (∀ j' ≥ j, l ≤ skip i k j') → NormFrom T R q n j) ∧
      (∀ j E' b, Nd q j E' b → ∃ E₁ a₁, Nd p (skip i k j) E₁ a₁ ∧ Above E a E₁ a₁ ∧ E₁ ⊆ E') ∧
      ∀ r, PartBelow p i E a r → Below q r := by
  obtain ⟨q, hq, h1, h2, h3, h4, h5, h6⟩ := exists_grow (ρ := ∅) (c := 0) hT hp h₀ hD hpD he heD
    hep (ZFSet.empty_subset _) (fun x hx ↦ (ZFSet.notMem_empty x hx).elim)
    (fun x _ y hy ↦ (ZFSet.notMem_empty y hy).elim) (by simp)
    (norm_from_zero ((mem_conds hT.mem).mp hp).2 i) k
  have hU : a ∪ ∅ = a := ZFSet.ext fun x ↦ ZFSet.mem_union.trans
    (or_iff_left (ZFSet.notMem_empty x))
  exact ⟨q, hq, h1, h2, hU ▸ h3, h4, h5, h6 rfl⟩

/-- The part of a system above a node. -/
theorem exists_part (hT : IsThinTree V T R) (hp : p ∈ conds V T R) (h₀ : Nd p i E a) :
    ∃ q ∈ conds V T R, Below q p ∧ (∀ x, InDom q x ↔ InDom p x) ∧ Nd q 0 E a ∧
      (∀ n l, NormFrom T R p n l → l ≤ i → NormFrom T R q n 0) ∧
      ∀ r, PartBelow p i E a r → Below q r := by
  have hps := ((mem_conds hT.mem).mp hp).2
  obtain ⟨q, hq, h1, h2, h3, h4, -, h5⟩ := exists_fill (e₀ := ∅) hT hp h₀ (isCone_dm hT.mem hp)
    (fun x ↦ (mem_dm hps).mpr) (by simp) (ZFSet.empty_subset _)
    (fun x hx ↦ (ZFSet.notMem_empty x hx).elim) 0
  have hU : E ∪ ∅ = E := ZFSet.ext fun x ↦ ZFSet.mem_union.trans
    (or_iff_left (ZFSet.notMem_empty x))
  exact ⟨q, hq, h1, fun x ↦ (h2 x).trans (mem_dm hps), hU ▸ h3, fun n l hn hl ↦ h4 n l 0 hn
    fun j _ ↦ hl.trans ((Nat.le_add_right i j).trans le_skip), h5⟩

/-- The set `G` is predense below `q`. -/
def Predense (V : Set ZFSet.{u}) [TransitiveModel V] (T R q G : ZFSet.{u}) : Prop :=
  ∀ r ∈ conds V T R, Below r q → ∃ g ∈ G, ∃ r' ∈ conds V T R, Below r' r ∧ Below r' g

theorem Predense.mono {G : ZFSet.{u}} (h : Predense V T R p G) (hq : Below q p) :
    Predense V T R q G := fun r hr hrq ↦ h r hr (hrq.trans hq)

/-- **Joining.** Finitely many systems whose roots are incompatible and above a node of `p` can be
joined to a system whose root is this node. -/
theorem exists_join {ι : Type*} [Finite ι] (hT : IsThinTree V T R) (hp : p ∈ conds V T R)
    (hw : Nd p l E a) {t F A : ι → ZFSet.{u}} (ht : ∀ s, t s ∈ conds V T R)
    (htp : ∀ s, Below (t s) p) (htD : ∀ s x, InDom (t s) x ↔ x ∈ D)
    (hr : ∀ s, Nd (t s) 0 (F s) (A s)) (hrw : ∀ s, Above E a (F s) (A s))
    (hra : ∀ s s', (∀ x ∈ F s, x ∈ F s' → (x ∈ A s ↔ x ∈ A s')) → s = s')
    (hn : ∀ s, NormFrom T R (t s) n 0)
    (hN : ∀ Y : Set ZFSet.{u}, (∀ y ∈ Y, y ∈ T) → Y.encard ≤ n → ∃ s, Off R (A s) E Y)
    {G : ι → ZFSet.{u}} (hG : ∀ s, G s ∈ V ∧ {g | g ∈ G s}.Finite ∧ Predense V T R (t s) (G s)) :
    ∃ q ∈ conds V T R, Below q p ∧ Nd q 0 E a ∧ NormFrom T R q n 0 ∧
      ∃ H ∈ V, {g | g ∈ H}.Finite ∧ (∀ g ∈ H, ∃ s, g ∈ G s) ∧ Predense V T R q H := by
  have hTV := hT.mem
  obtain ⟨F₀, hF₀, hF₀p, hF₀d, hF₀r, -, -⟩ := exists_part hT hp hw
  obtain ⟨hF₀V, hF₀s⟩ := (mem_conds hTV).mp hF₀
  have hts s := ((mem_conds hTV).mp (ht s)).2
  have hroot {E' a'} (h : Nd F₀ 0 E' a') : E' = E ∧ a' = a := by
    obtain ⟨E₁, a₁, -, h1⟩ := hF₀s.root
    exact ⟨(h1 _ _ h).1.trans (h1 _ _ hF₀r).1.symm, (h1 _ _ h).2.trans (h1 _ _ hF₀r).2.symm⟩
  have hroot' {s E' a'} (h : Nd (t s) 0 E' a') : E' = F s ∧ a' = A s := by
    obtain ⟨E₁, a₁, -, h1⟩ := (hts s).root
    exact ⟨(h1 _ _ h).1.trans (h1 _ _ (hr s)).1.symm, (h1 _ _ h).2.trans (h1 _ _ (hr s)).2.symm⟩
  obtain ⟨C, hC, -, hCe⟩ := exists_isFiniteIn_of_finite (M := V) (Set.finite_range t) (by
    rintro _ ⟨s, rfl⟩
    exact ((mem_conds hTV).mp (ht s)).1)
  have hCe' : {q | q ∈ C} = Set.range t := Set.ext hCe
  obtain ⟨s₀, -⟩ := hN ∅ (fun _ h ↦ h.elim) (by simp)
  have hgr : Grafts T R F₀ 0 C (· ∈ D) := by
    refine ⟨hF₀s, fun q hq ↦ ?_, hCe' ▸ Set.finite_range t, fun q hq x ↦ ?_,
      fun x hx ↦ (htD s₀ x).mp ((htp s₀).1 x ((hF₀d x).mp hx)), fun q hq E' a' h ↦ ?_,
        fun q hq q' hq' E₁ a₁ E₂ a₂ h1 h2 hc ↦ ?_, fun E' a' h ↦ ?_⟩
    · obtain ⟨s, rfl⟩ := (hCe q).mp hq
      exact hts s
    · obtain ⟨s, rfl⟩ := (hCe q).mp hq
      exact htD s x
    · obtain ⟨s, rfl⟩ := (hCe q).mp hq
      obtain ⟨rfl, rfl⟩ := hroot' h
      exact ⟨E, a, hF₀r, hrw s⟩
    · obtain ⟨s, rfl⟩ := (hCe q).mp hq
      obtain ⟨s', rfl⟩ := (hCe q').mp hq'
      obtain ⟨rfl, rfl⟩ := hroot' h1
      obtain ⟨rfl, rfl⟩ := hroot' h2
      rw [hra s s' hc]
    · obtain ⟨rfl, rfl⟩ := hroot h
      exact ⟨t s₀, (hCe _).mpr ⟨s₀, rfl⟩, F s₀, A s₀, hr s₀, hrw s₀⟩
  obtain ⟨q, hqV, hq⟩ := exists_graft hTV hF₀V hC hgr
  have hqs := hq.isSys hgr
  obtain ⟨H, hH, -, hHe⟩ := exists_isFiniteIn_of_finite (M := V)
    (Set.finite_iUnion fun s ↦ (hG s).2.1) (Set.iUnion_subset fun s g hg ↦
      TransitiveModel.trans (hG s).1 hg)
  have hHe' : {g | g ∈ H} = ⋃ s, {g | g ∈ G s} := Set.ext hHe
  refine ⟨q, (mem_conds hTV).mpr ⟨hqV, hqs⟩, hq.below hgr (fun q hq ↦ ?_) (fun j hj E' a' h ↦ ?_),
    (hq.low le_rfl).mpr hF₀r, fun j _ E' a' h ↦ ?_, H, hH, hHe' ▸ Set.finite_iUnion fun s ↦
      (hG s).2.1, fun g hg ↦ Set.mem_iUnion.mp ((hHe g).mp hg), fun r hr hrq ↦ ?_⟩
  · obtain ⟨s, rfl⟩ := (hCe q).mp hq
    exact htp s
  · obtain rfl := Nat.le_zero.mp hj
    obtain ⟨rfl, rfl⟩ := hroot h
    exact ⟨l, E', a', hw, .self⟩
  · rcases hq.nd.mp h with ⟨hj, h⟩ | ⟨i, rfl, q', hq', h⟩
    · obtain rfl := Nat.le_zero.mp hj
      obtain ⟨rfl, rfl⟩ := hroot h
      refine hq.norm_mid fun Y hY hc ↦ ?_
      obtain ⟨s, hs⟩ := hN Y hY hc
      exact ⟨t s, (hCe _).mpr ⟨s, rfl⟩, F s, A s, hr s, hrw s, hs⟩
    · obtain ⟨s, rfl⟩ := (hCe q').mp hq'
      exact hq.norm_high hq' (hn s i (Nat.zero_le i) _ _ h)
  · have hrs := ((mem_conds hTV).mp hr).2
    obtain ⟨q', hq', k, hk⟩ := hq.exists_partBelow hgr hrs hrq
    obtain ⟨s, rfl⟩ := (hCe q').mp hq'
    obtain ⟨E₁, a₁, h₁, hb⟩ := hk k le_rfl
    obtain ⟨r₁, hr₁, hr₁r, -, -, -, h₂⟩ := exists_part hT hr h₁
    obtain ⟨g, hg, r₂, hr₂, h3, h4⟩ := (hG s).2.2 r₁ hr₁ (h₂ _ hb)
    exact ⟨g, (hHe g).mpr (Set.mem_iUnion.mpr ⟨s, hg⟩), r₂, hr₂, h3.trans hr₁r, h4⟩

end TopologyByExample.Forcing.CompactLSpaces
