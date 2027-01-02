/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster, David R. MacIver
-/
module

public import TopologyByExample.Spaces.AlmostDisjointMotion.Generic
public import Mathlib.SetTheory.Cardinal.Continuum
import Mathlib.Tactic
import Mathlib.SetTheory.Cardinal.Arithmetic
import TopologyByExample.Theorems.CubeRecursion

/-!
# An almost disjoint system and a reserved set

We choose one set for every unwanted permutation, all on different schedules. The translates of the
chosen sets form an almost disjoint system which no unwanted permutation preserves. One schedule is
left over. Its points give an infinite set on which each group element agrees, up to finitely many
points, with its projection to the first finite group.

The approximation argument adapts the corresponding proofs from `MotionSystem`, `MotionExtend` and
`MotionSpace`, written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.

The argument adapts parts of `MotionFrame` and `MotionSpace`, written by Claude Opus 5.6
(Anthropic's AI model) working under the direction of Deklan Webster.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver. Reorganised as a library module by Claude (Anthropic's AI model) working under
the direction of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace
open scoped Pointwise

namespace TopologyByExample.AlmostDisjointMotion

noncomputable section

namespace Schedules

variable {G X : Type} [Group G] [MulAction G X] {Φ : Relative G X} {P : Plan Φ}
  {B : Set ℕ}

open Cardinal

/-! ### A diagonal choice over all permutations -/

variable {ι : Type}

theorem avoid_bans {A : Set Label} (hA : #A < 𝔠) : ∃ r : Label, r ∉ A := by
  by_contra! h
  have e : A = Set.univ := eq_univ_of_forall h
  rw [e, mk_univ, show #Label = 𝔠 from mk_set_nat] at hA
  exact lt_irrefl _ hA

theorem chooseLabels [LinearOrder ι] [WellFoundedLT ι] [Countable G]
    (hι : ∀ α : ι, #(Iio α) < 𝔠)
    (h : ι → Equiv.Perm X) (f : ι → Label → Set X)
    (hf : ∀ α, Injective (f α)) (hk : ∀ α r (g : G), h α '' f α r ≠ g • f α r) :
    ∃ s : ι → Label, Injective s ∧ (∀ α, s α ≠ ∅) ∧
      ∀ α β (g : G), h α '' f α (s α) ≠ g • f β (s β) := by
  let A (α β : ι) (r : Label) := {r} ∪
    range (fun g : G ↦ invFun (f α) ((h α).symm '' (g • f β r))) ∪
    range (fun g : G ↦ invFun (f α) (g • (h β '' f β r)))
  have hA (α β : ι) (r : Label) : (A α β r).Countable :=
    ((countable_singleton _).union (countable_range _)).union (countable_range _)
  obtain ⟨s, hs⟩ := CubeFaces.exists_rec (fun α (s : ι → Label) r ↦
      r ≠ ∅ ∧ ∀ β < α, r ∉ A α β (s β))
    (fun α f g r hfg hr ↦ ⟨hr.1, fun β hβ ↦ by rw [← hfg β hβ]; exact hr.2 β hβ⟩) fun α s ↦ by
      let S := ⋃ β : Iio α, A α β (s β)
      have hS : #S < 𝔠 := by
        refine (mk_iUnion_le (fun β : Iio α ↦ A α β (s β))).trans_lt ?_
        exact mul_lt_of_lt aleph0_lt_continuum.le (hι α)
          ((ciSup_le' fun β : Iio α ↦ (hA α β (s β)).le_aleph0).trans_lt aleph0_lt_continuum)
      obtain ⟨r, hr⟩ := avoid_bans ((mk_union_le S {∅}).trans_lt
        (add_lt_of_lt aleph0_lt_continuum.le hS
          ((countable_singleton _).le_aleph0.trans_lt aleph0_lt_continuum)))
      exact ⟨r, fun e ↦ hr (.inr e), fun β hβ e ↦ hr (.inl (mem_iUnion.2 ⟨⟨β, hβ⟩, e⟩))⟩
  have hne (α β : ι) (hβα : β < α) : s α ≠ s β :=
    fun e ↦ (hs α).2 β hβα (.inl (.inl e))
  refine ⟨s, fun α β e ↦ ?_, fun α ↦ (hs α).1, ?_⟩
  · exact le_antisymm (le_of_not_gt (fun h ↦ hne α β h e)) (le_of_not_gt (fun h ↦ hne β α h e.symm))
  · intro α β g e
    rcases lt_trichotomy α β with h1 | rfl | h1
    · refine (hs β).2 α h1 (.inr ⟨g⁻¹, ?_⟩)
      change invFun (f β) (g⁻¹ • (h α '' f α (s α))) = s β
      rw [e, inv_smul_smul, leftInverse_invFun (hf β)]
    · exact hk α _ g e
    · refine (hs α).2 β h1 (.inl (.inr ⟨g, ?_⟩))
      change invFun (f α) ((h α).symm '' (g • f β (s β))) = s α
      rw [← e, Equiv.symm_image_image, leftInverse_invFun (hf α)]

/-- All images of the given sets under the group. -/
def orbitFamily (G : Type) [Group G] [MulAction G X] (D : ι → Set X) : Set (Set X) :=
  {A | ∃ α, ∃ g : G, g • D α = A}

theorem family_system [Nonempty ι] {paths : Label → Set ℕ}
    (hp : ∀ r s, r ≠ s → (paths r ∩ paths s).Finite) (h₀ : (paths ∅).Infinite)
    {s : ι → Label} (hs : Injective s) (hn : ∀ α, s α ≠ ∅)
    {D : ι → Set X} (hd : ∀ α, Good P (paths (s α)) (s α) (D α)) :
    Family Φ (orbitFamily G D) := by
  have hinf : (P.pool (paths ∅)).Infinite := by
    intro hf
    obtain ⟨y, hy, hy', -⟩ := (Stable.bot P).fresh h₀ hf 0
    exact hy' hy
  have hfin {C : Set X} (hC : Small (orbitFamily G D) C) :
      (P.pool (paths ∅) ∩ C).Finite := by
    obtain ⟨F, W, hF, hW, hc, rfl⟩ := hC
    rw [inter_union_distrib_left, sUnion_eq_biUnion, inter_iUnion₂]
    refine (hF.inter_of_right _).union (hW.biUnion ?_)
    intro A hA
    obtain ⟨α, k, rfl⟩ := hc hA
    simpa only [one_smul] using near_inter (P := P) (D := P.pool (paths ∅))
      (hp _ _ (hn α).symm) (by simp) (hd α).near 1 k
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · rintro g _ ⟨α, k, rfl⟩
    exact ⟨α, g * k, mul_smul g k (D α)⟩
  · rintro _ ⟨α, k, rfl⟩
    exact (hd α).inf.image (MulAction.injective k).injOn
  · rintro _ ⟨α, g, rfl⟩ _ ⟨β, k, rfl⟩ hne
    by_cases hab : α = β
    · subst β
      exact (hd α).ad g k hne
    exact near_inter (hp _ _ (hs.ne hab)) (hd α).near (hd β).near g k
  · rintro _ ⟨F, W, hF, hW, hc, rfl⟩ a ha b hb n
    choose col hcol using fun α ↦ (hd α).move
    let c := invFun s
    let color : Label → Bool := fun r ↦ col (c r)
    have hW' : ∀ A : W, ∃ α, ∃ g : G, g • D α = A.val := fun A ↦ hc A.property
    choose α k hk using hW'
    have hWf : Finite W := hW.to_subtype
    have hm (A : W) : ∀ᶠ j in atTop, P.pair j = (a, b) →
        P.color (s (α A)) j = color (s (α A)) → ∀ y ∈ A.val, P.t j • y = y := by
      have h1 := hcol (α A) (k A) a b
      rw [show color (s (α A)) = col (α A) from congrArg col (leftInverse_invFun hs _)]
      rw [hk] at h1
      exact h1 (fun e ↦ ha (.inr ⟨_, A.property, e⟩)) (fun e ↦ hb (.inr ⟨_, A.property, e⟩))
    obtain ⟨N, hN⟩ := eventually_atTop.1 (((hF.eventually_all.2 fun x _ ↦ P.points x).and
      (eventually_all.2 hm)).and (eventually_ge_atTop n))
    obtain ⟨j, hj, hp, hs'⟩ := P.more (range (s ∘ α)) (finite_range _) color a b N
    obtain ⟨⟨h1, h2⟩, h3⟩ := hN j hj
    refine ⟨P.t j, ?_, ?_, ?_⟩
    · rw [← Φ.ret_ret n _ (h3.trans (P.strict.id_le j)), P.ker, map_one]
    · rintro y (hy | ⟨A, hA, hy⟩)
      · have hy' := h1 y hy
        simp only [hp] at hy'
        exact hy' (fun e ↦ ha (.inl (e ▸ hy))) (fun e ↦ hb (.inl (e ▸ hy)))
      · exact h2 ⟨A, hA⟩ hp (hs' _ ⟨⟨A, hA⟩, rfl⟩) _ hy
    · simpa only [hp] using P.send j
  · intro C hC
    have h : (P.pool (paths ∅) \ C).Infinite := by
      intro hf
      exact hinf ((hf.union (hfin hC)).subset fun x hx ↦
        (em (x ∈ C)).elim (fun e ↦ .inr ⟨hx, e⟩) fun e ↦ .inl ⟨hx, e⟩)
    obtain ⟨x, hx⟩ := h.nonempty
    obtain ⟨y, hy, hxy⟩ := not_subset.1 (show ¬P.pool (paths ∅) \ C ⊆ {x} from
      fun e ↦ h ((finite_singleton x).subset e))
    exact ⟨x, hx.2, y, hy.2, fun e ↦ hxy e.symm⟩

end Schedules

namespace Reserve

open Schedules

variable {G X : Type} [Group G] [MulAction G X] {Φ : Relative G X}
  {𝒟 : Set (Set X)} {E : Set X}

/-- Extra motions fixing all points of an infinite set except possibly the endpoints. -/
structure Protected (Φ : Relative G X) (𝒟 : Set (Set X)) (E : Set X) : Prop where
  sys : Family Φ 𝒟
  inf : E.Infinite
  sparse : ∀ D ∈ 𝒟, (D ∩ E).Finite
  inv : ∀ k ∈ Φ.lev 0, ∀ x ∈ E, k • x ∈ E
  fix : ∀ g : G, {x ∈ E | g • x ≠ Φ.ret 0 g • x}.Finite
  move : ∀ C, Small 𝒟 C → ∀ a ∉ C, ∀ b ∉ C, ∃ g : G, g • a = b ∧
    (∀ x ∈ C, g • x = x) ∧ ∀ x ∈ E, x ≠ a → x ≠ b → g • x = x

/-- Permutations preserving the family are given by group elements. -/
def Rigid (G : Type) [Group G] [MulAction G X] (𝒟 : Set (Set X)) : Prop :=
  ∀ k : Equiv.Perm X, (∀ D ∈ 𝒟, k '' D ∈ 𝒟) → ∃ g : G, ∀ p, k p = g • p

/-- Each point of the set is the image of a point of a stage, and at this stage group elements act
on it by their first retraction. -/
def Reserved (P : Plan Φ) (E : Set X) : Prop :=
  ∀ x ∈ E, ∃ n y, y ∈ P.Y n ∧ (∃ k ∈ Φ.lev 0, k • y = x) ∧
    ∀ g ∈ Φ.lev (P.L n), g • x = Φ.ret 0 g • x

open Cardinal

theorem protectFamily {ι : Type} [Nonempty ι] {P : Plan Φ} {paths : Label → Set ℕ}
    (hp : ∀ r s, r ≠ s → (paths r ∩ paths s).Finite) (h₀ : (paths ∅).Infinite)
    {s : ι → Label} (hs : Injective s) (hn : ∀ α, s α ≠ ∅)
    {D : ι → Set X} (hd : ∀ α, Good P (paths (s α)) (s α) (D α)) :
    ∃ E, Protected Φ (orbitFamily G D) E ∧ Reserved P E := by
  choose y hy hf using fun n ↦ P.rich n (Φ.lev (P.L n) ⊓ (Φ.ret 0).ker)
    inf_le_left inf_le_right
  have hinj : Injective y := by
    have hne {m n : ℕ} (hmn : m < n) : y m ≠ y n := by
      intro e
      have h := P.sep m n hmn 1 (one_mem _) _ (hy m)
      rw [one_smul, e] at h
      exact h (hy n)
    intro m n e
    exact le_antisymm (le_of_not_gt fun h ↦ hne h e.symm) (le_of_not_gt fun h ↦ hne h e)
  let E := (Φ.lev 0 : Set G) • (y '' paths ∅)
  have hE : y '' paths ∅ ⊆ P.pool (paths ∅) := by
    rintro _ ⟨n, hn, rfl⟩
    exact mem_iUnion₂.2 ⟨n, hn, hy n⟩
  have hi : E.Infinite := (h₀.image hinj.injOn).mono fun x hx ↦
    ⟨1, one_mem _, x, hx, one_smul _ _⟩
  have fixed (n : ℕ) (g : G) (hg : g ∈ Φ.lev (P.L n)) (k : G) (hk : k ∈ Φ.lev 0) :
      g • k • y n = Φ.ret 0 g • k • y n := by
    let u := (Φ.ret 0 g * k)⁻¹ * (g * k)
    have hk' := Φ.mono (Nat.zero_le (P.L n)) hk
    have h1 := Φ.mono (Nat.zero_le (P.L n)) (Φ.ret_mem 0 g)
    have hu : u ∈ Φ.lev (P.L n) := mul_mem (inv_mem (mul_mem h1 hk')) (mul_mem hg hk')
    have he : Φ.ret 0 u = 1 := by
      simp only [u, map_mul, map_inv, Φ.ret_ret 0 0 le_rfl, inv_mul_cancel]
    have h := (hf n u hu).2 ⟨hu, he⟩
    rwa [show u = (Φ.ret 0 g * k)⁻¹ * (g * k) from rfl, mul_smul, inv_smul_eq_iff,
      mul_smul, mul_smul] at h
  have hact (j : ℕ) (x : X) (hx : x ∈ E) (ha : x ≠ (P.pair j).1)
      (hb : x ≠ (P.pair j).2) : P.t j • x = x := by
    obtain ⟨k, hk, _, ⟨n, -, rfl⟩, rfl⟩ := hx
    rcases le_or_gt n j with hnj | hnj
    · exact P.act n j hnj k (Φ.mono (Nat.zero_le _) hk) _ (hy n) ha hb
    · have ht := Φ.mono (P.strict.monotone hnj) (P.lev j)
      have h := fixed n _ ht k hk
      rwa [← Φ.ret_ret 0 _ (Nat.zero_le (P.L j)), P.ker, map_one, one_smul] at h
  refine ⟨E, ⟨family_system hp h₀ hs hn hd, hi, ?_, ?_, ?_, ?_⟩, ?_⟩
  · rintro _ ⟨α, k, rfl⟩
    refine ((Φ.fin 0).biUnion (fun g _ ↦ near_inter (E := y '' paths ∅) (hp _ _ (hn α))
      (hd α).near (by rw [sdiff_eq_empty.2 hE]; exact finite_empty) k g)).subset ?_
    rintro x ⟨hx, g, hg, z, hz, he⟩
    exact mem_biUnion hg ⟨hx, z, hz, he⟩
  · rintro g hg _ ⟨k, hk, x, hx, rfl⟩
    exact ⟨g * k, mul_mem hg hk, x, hx, mul_smul _ _ _⟩
  · intro g
    obtain ⟨N, hN⟩ := eventually_atTop.1 (P.exh g)
    refine ((Φ.fin 0).smul ((finite_lt_nat N).image y)).subset ?_
    rintro _ ⟨⟨k, hk, _, ⟨n, -, rfl⟩, rfl⟩, hne⟩
    exact ⟨k, hk, y n, ⟨n, lt_of_not_ge fun hn' ↦ hne (fixed n g (hN _ hn') k hk), rfl⟩, rfl⟩
  · rintro _ ⟨F, W, hF, hW, hc, rfl⟩ a ha b hb
    choose col hcol using fun α ↦ (hd α).move
    let color : Label → Bool := fun r ↦ col (invFun s r)
    have hW' : ∀ A : W, ∃ α, ∃ g : G, g • D α = A.val := fun A ↦ hc A.property
    choose α k hk using hW'
    have hWf : Finite W := hW.to_subtype
    have hm (A : W) : ∀ᶠ j in atTop, P.pair j = (a, b) →
        P.color (s (α A)) j = color (s (α A)) → ∀ y ∈ A.val, P.t j • y = y := by
      have h1 := hcol (α A) (k A) a b
      rw [show color (s (α A)) = col (α A) from congrArg col (leftInverse_invFun hs _)]
      rw [hk] at h1
      exact h1 (fun e ↦ ha (.inr ⟨_, A.property, e⟩)) (fun e ↦ hb (.inr ⟨_, A.property, e⟩))
    obtain ⟨N, hN⟩ := eventually_atTop.1 ((hF.eventually_all.2 fun x _ ↦ P.points x).and
      (eventually_all.2 hm))
    obtain ⟨j, hj, hp, hs'⟩ := P.more (range (s ∘ α)) (finite_range _) color a b N
    obtain ⟨h1, h2⟩ := hN j hj
    refine ⟨P.t j, ?_, ?_, ?_⟩
    · simpa only [hp] using P.send j
    · rintro y (hy | ⟨A, hA, hy⟩)
      · have hy' := h1 y hy
        simp only [hp] at hy'
        exact hy' (fun e ↦ ha (.inl (e ▸ hy))) (fun e ↦ hb (.inl (e ▸ hy)))
      · exact h2 ⟨A, hA⟩ hp (hs' _ ⟨⟨A, hA⟩, rfl⟩) _ hy
    · simpa only [hp] using hact j
  · rintro _ ⟨k, hk, _, ⟨n, -, rfl⟩, rfl⟩
    exact ⟨n, y n, hy n, ⟨k, hk, rfl⟩, fun g hg ↦ fixed n g hg k hk⟩

theorem foreign_perm (Φ : Relative G X) : ∃ h : Equiv.Perm X, Foreign G h := by
  classical
  obtain ⟨a, -⟩ := Φ.rich 0 ⊥ bot_le bot_le ∅ finite_empty
  obtain ⟨b, hb, -⟩ := Φ.rich 0 ⊥ bot_le bot_le _ (finite_singleton a)
  have hab : a ≠ b := fun h ↦ hb h.symm
  refine ⟨Equiv.swap a b, fun g ↦ ?_⟩
  obtain ⟨n, hn⟩ := Φ.exh g
  obtain ⟨x, hx, hs⟩ := Φ.rich n ⊥ bot_le bot_le {a, b} (toFinite _)
  by_contra! h
  have he := h x
  rw [Equiv.swap_apply_of_ne_of_ne (fun e ↦ hx (.inl e)) (fun e ↦ hx (.inr e))] at he
  have h1 := h a
  rw [Subgroup.mem_bot.1 ((hs g hn).1 he.symm), one_smul, Equiv.swap_apply_left] at h1
  exact hab h1.symm

theorem select_system [Countable X] (P : Plan Φ) (Q : Equiv.Perm X → Prop) (R : Set X → Prop)
    (hbad : ∃ k, ¬Q k)
    (hcan : ∀ (k : Equiv.Perm X), ¬Q k → ∀ r (B : Set ℕ), B.Infinite →
      ∃ D, Good P B r D ∧ (∀ g : G, k '' D ≠ g • D) ∧ R D)
    (hinv : ∀ D, R D → ∀ g : G, R (g • D)) :
    ∃ 𝒟 E, Protected Φ 𝒟 E ∧ Reserved P E ∧ (∀ D ∈ 𝒟, R D) ∧
      ∀ k : Equiv.Perm X, (∀ D ∈ 𝒟, k '' D ∈ 𝒟) → Q k := by
  let BadPerm := {h : Equiv.Perm X // ¬Q h}
  obtain ⟨k, hk⟩ := hbad
  have hb : Nonempty BadPerm := ⟨k, hk⟩
  have := Φ.countable
  let ι := continuum.{0}.ord.ToType
  have hι : #ι = 𝔠 := mk_ord_toType _
  have hI (ξ : ι) : #(Iio ξ) < 𝔠 := by
    exact (Cardinal.mk_Iio_lt ξ (by rw [hι, Ordinal.type_toType])).trans_eq hι
  have hle : #BadPerm ≤ #ι := by
    refine (mk_le_of_injective (f := fun σ : BadPerm ↦ (σ.val : X → X))
      (DFunLike.coe_injective.comp Subtype.val_injective)).trans ?_
    rw [hι, ← power_def, ← aleph0_power_aleph0]
    exact (power_le_power_right mk_le_aleph0).trans
      (power_le_power_left aleph0_ne_zero mk_le_aleph0)
  obtain ⟨e⟩ := (Cardinal.le_def _ _).1 hle
  have : Nonempty ι := hb.map e
  let h (α : ι) := (invFun e α).val
  obtain ⟨B, hB, hp⟩ := paths
  choose f hf hk hr using fun (α : ι) r ↦ hcan _ (invFun e α).property r (B r) (hB r)
  have hinj (α : ι) : Injective (f α) := by
    intro r s he
    by_contra hne
    have h1 := near_inter (hp r s hne) (hf α r).near (hf α s).near (1 : G) 1
    rw [he, one_smul, inter_self] at h1
    exact (hf α s).inf h1
  obtain ⟨s, hs, hn, hd⟩ := chooseLabels (G := G) hI h f hinj hk
  let D (α : ι) := f α (s α)
  obtain ⟨E, hE, hR⟩ := protectFamily hp (hB ∅) hs hn (fun α ↦ hf α (s α))
  refine ⟨orbitFamily G D, E, hE, hR, ?_, ?_⟩
  · rintro _ ⟨α, g, rfl⟩
    exact hinv _ (hr α (s α)) g
  intro k hpres
  by_contra hbad
  obtain ⟨α, hα⟩ := invFun_surjective e.injective (⟨k, hbad⟩ : BadPerm)
  have he : h α = k := congrArg Subtype.val hα
  obtain ⟨β, g, hg⟩ := hpres (D α) ⟨α, 1, one_smul _ _⟩
  exact hd α β g (by rw [he]; exact hg.symm)

theorem protected_system [Countable X] (Φ : Relative G X) :
    ∃ 𝒟 E, Protected Φ 𝒟 E ∧ Rigid G 𝒟 := by
  obtain ⟨P, hP⟩ := plan Φ
  let Q (k : Equiv.Perm X) := ∃ g : G, ∀ p, k p = g • p
  have hn (k : Equiv.Perm X) : ¬Q k ↔ Foreign G k := by simp [Q, Foreign]
  obtain ⟨𝒟, E, H, -, -, hr⟩ := select_system P Q (fun _ ↦ True)
    ((foreign_perm Φ).imp fun _ h ↦ (hn _).2 h) (fun k hk r _ hb ↦ by
      obtain ⟨D, hD, hf⟩ := candidate P hP r hb ((hn k).1 hk)
      exact ⟨D, hD, hf, trivial⟩) (fun _ _ _ ↦ trivial)
  exact ⟨𝒟, E, H, hr⟩

end Reserve

end

end TopologyByExample.AlmostDisjointMotion
