/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.EightModels.Trees.Patterns
import TopologyByExample.Wip.EightModels.Iteration.Mixing
import TopologyByExample.Forcing.Examples.SuslinNSVModel

/-!
# Permutations of the stages

A permutation `σ` of `κ` in the ground model moves the arguments of the countable partial functions
on `κ`. It carries every generic filter for the preparation to a generic filter, with the same
generic extension. A pattern whose domain consists of fixed points of `σ` is not moved.

The construction follows the notes on eight models with a small category cover in pull request 1717
of this repository, written by Codex (OpenAI's AI model) under the direction of David R. MacIver.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.EightModels

open TransitiveModel TopologyByExample.EightModels.Trees

/-- The set `σ` is the graph of a permutation of `κ`. -/
structure IsPerm (κ σ : ZFSet.{u}) : Prop where
  pairs : ∀ z ∈ σ, ∃ a ∈ κ, ∃ b ∈ κ, z = ZFSet.pair a b
  total : ∀ a ∈ κ, ∃ b, ZFSet.pair a b ∈ σ
  onto : ∀ b ∈ κ, ∃ a, ZFSet.pair a b ∈ σ
  right : ∀ a b b', ZFSet.pair a b ∈ σ → ZFSet.pair a b' ∈ σ → b = b'
  left : ∀ a a' b, ZFSet.pair a b ∈ σ → ZFSet.pair a' b ∈ σ → a = a'

/-- The set of pairs `(b, a)` with `(a, b) ∈ σ`. -/
noncomputable def swap (κ σ : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.pairSep (fun b a ↦ ZFSet.pair a b ∈ σ) κ κ

/-- The function `t` with its arguments moved by `σ`. -/
noncomputable def permute (σ t : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.pairSep (fun b x ↦ ∃ a ∈ dom t, ZFSet.pair a b ∈ σ ∧ ZFSet.pair a x ∈ t) (ran σ) (ran t)

variable {κ S σ s t a b x i : ZFSet.{u}}

theorem mem_permute : ZFSet.pair b x ∈ permute σ t ↔
    ∃ a, ZFSet.pair a b ∈ σ ∧ ZFSet.pair a x ∈ t :=
  pair_mem_pairSep_iff.trans ⟨fun ⟨_, _, a, _, h⟩ ↦ ⟨a, h⟩, fun ⟨a, h, h'⟩ ↦
    ⟨mem_ran.mpr ⟨a, h⟩, mem_ran.mpr ⟨a, h'⟩, a, mem_dom.mpr ⟨x, h'⟩, h, h'⟩⟩

theorem exists_pair_of_mem_permute {z : ZFSet.{u}} (h : z ∈ permute σ t) :
    ∃ b x, z = ZFSet.pair b x := by
  obtain ⟨b, -, x, -, h, -⟩ := ZFSet.mem_pairSep.mp h
  exact ⟨b, x, h⟩

theorem mem_dom_permute : b ∈ dom (permute σ t) ↔ ∃ a ∈ dom t, ZFSet.pair a b ∈ σ := by
  simp only [mem_dom, mem_permute]
  exact ⟨fun ⟨x, a, h, h'⟩ ↦ ⟨a, ⟨x, h'⟩, h⟩, fun ⟨a, ⟨x, h'⟩, h⟩ ↦ ⟨x, a, h, h'⟩⟩

namespace IsPerm

variable (hσ : IsPerm κ σ)
include hσ

theorem mem_left (h : ZFSet.pair a b ∈ σ) : a ∈ κ := by
  obtain ⟨a', ha, b', -, h⟩ := hσ.pairs _ h
  exact (ZFSet.pair_inj.mp h).1 ▸ ha

theorem mem_right (h : ZFSet.pair a b ∈ σ) : b ∈ κ := by
  obtain ⟨a', -, b', hb, h⟩ := hσ.pairs _ h
  exact (ZFSet.pair_inj.mp h).2 ▸ hb

theorem mem_swap : ZFSet.pair b a ∈ swap κ σ ↔ ZFSet.pair a b ∈ σ :=
  pair_mem_pairSep_iff.trans ⟨fun h ↦ h.2.2, fun h ↦ ⟨hσ.mem_right h, hσ.mem_left h, h⟩⟩

theorem swap : IsPerm κ (EightModels.swap κ σ) where
  pairs z hz := by
    obtain ⟨b, hb, a, ha, h, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ⟨b, hb, a, ha, h⟩
  total b hb := (hσ.onto b hb).imp fun _ ↦ hσ.mem_swap.mpr
  onto a ha := (hσ.total a ha).imp fun _ ↦ hσ.mem_swap.mpr
  right b a a' h h' := hσ.left a a' b (hσ.mem_swap.mp h) (hσ.mem_swap.mp h')
  left b b' a h h' := hσ.right a b b' (hσ.mem_swap.mp h) (hσ.mem_swap.mp h')

theorem swap_swap : EightModels.swap κ (EightModels.swap κ σ) = σ := by
  refine ext_pairs (fun z hz ↦ ?_) (fun z hz ↦ ?_) fun a b ↦ ?_
  · obtain ⟨a, -, b, -, h⟩ := hσ.swap.swap.pairs z hz
    exact ⟨a, b, h⟩
  · obtain ⟨a, -, b, -, h⟩ := hσ.pairs z hz
    exact ⟨a, b, h⟩
  · rw [hσ.swap.mem_swap, hσ.mem_swap]

theorem permute_swap (ht : t ⊆ ZFSet.prod κ S) :
    permute (EightModels.swap κ σ) (permute σ t) = t := by
  refine ext_pairs (fun z ↦ exists_pair_of_mem_permute) (fun z hz ↦ ?_) fun a x ↦ ?_
  · obtain ⟨a, -, x, -, h⟩ := ZFSet.mem_prod.mp (ht hz)
    exact ⟨a, x, h⟩
  · simp only [mem_permute, hσ.mem_swap]
    constructor
    · rintro ⟨b, h, a', h', hx⟩
      exact hσ.left a a' b h h' ▸ hx
    · intro hx
      obtain ⟨b, hb⟩ := hσ.total a (ZFSet.pair_mem_prod.mp (ht hx)).1
      exact ⟨b, hb, a, hb, hx⟩

/-- Functions whose arguments are fixed points are not moved. -/
theorem permute_eq (hi : ∀ a ∈ i, ZFSet.pair a a ∈ σ) (ht : IsFunction t) (hti : dom t ⊆ i) :
    permute σ t = t := by
  refine ext_pairs (fun z ↦ exists_pair_of_mem_permute) (fun z hz ↦ ht.1 z hz) fun a x ↦ ?_
  rw [mem_permute]
  constructor
  · rintro ⟨a', h, hx⟩
    exact hσ.right a' a' a (hi a' (hti (mem_dom.mpr ⟨x, hx⟩))) h ▸ hx
  · exact fun hx ↦ ⟨a, hi a (hti (mem_dom.mpr ⟨x, hx⟩)), hx⟩

theorem almost (h : Almost s t) : Almost (permute σ s) (permute σ t) := by
  refine ⟨fun b hb ↦ ?_, ?_⟩
  · obtain ⟨a, ha, hab⟩ := mem_dom_permute.mp hb
    exact mem_dom_permute.mpr ⟨a, h.1 ha, hab⟩
  · choose f hf using fun a : κ ↦ hσ.total a.val a.property
    have hfin := h.2
    classical
    refine (hfin.image fun a ↦ if h : a ∈ κ then f ⟨a, h⟩ else ∅).subset ?_
    rintro b ⟨x, y, hx, hy, hne⟩
    obtain ⟨a, hab, hx⟩ := mem_permute.mp hx
    obtain ⟨a', hab', hy⟩ := mem_permute.mp hy
    obtain rfl := hσ.left a a' b hab hab'
    have ha := hσ.mem_left hab
    refine ⟨a, ⟨x, y, hx, hy, hne⟩, ?_⟩
    simp only [ha, ↓reduceDIte]
    exact hσ.right a _ _ (hf ⟨a, ha⟩) hab

end IsPerm

section Model

variable {M : Set ZFSet.{u}} [TransitiveModel M]

theorem definable_permute : Definable3 M fun y σ t ↦ y = permute σ t := by
  have h : Definable3 M fun y σ t ↦ (∀ z ∈ y, ∃ b ∈ M, ∃ x ∈ M, z = ZFSet.pair b x ∧
      ∃ a ∈ M, ZFSet.pair a b ∈ σ ∧ ZFSet.pair a x ∈ t) ∧ ∀ a ∈ M, ∀ b ∈ M, ∀ x ∈ M,
        ZFSet.pair a b ∈ σ → ZFSet.pair a x ∈ t → ZFSet.pair b x ∈ y := by zfdef
  refine h.of_iff fun ρ hρ ↦ ⟨fun ⟨h₁, h₂⟩ ↦ ?_, fun h ↦ ?_⟩
  · refine ext_pairs (fun z hz ↦ ?_) (fun z ↦ exists_pair_of_mem_permute) fun b x ↦ ?_
    · obtain ⟨b, -, x, -, h, -⟩ := h₁ z hz
      exact ⟨b, x, h⟩
    · rw [mem_permute]
      constructor
      · intro hz
        obtain ⟨b', -, x', -, h, a, -, h'⟩ := h₁ _ hz
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h
        exact ⟨a, h'⟩
      · rintro ⟨a, h, h'⟩
        have h1 := of_pair_mem (trans (hρ 1) h)
        exact h₂ a h1.1 b h1.2 x (of_pair_mem (trans (hρ 2) h')).2 h h'
  · rw [h]
    refine ⟨fun z hz ↦ ?_, fun a _ b _ x _ h h' ↦ mem_permute.mpr ⟨a, h, h'⟩⟩
    obtain ⟨b, x, rfl⟩ := exists_pair_of_mem_permute hz
    obtain ⟨a, h, h'⟩ := mem_permute.mp hz
    have h1 := of_pair_mem (trans (hρ 1) h)
    exact ⟨b, h1.2, x, (of_pair_mem (trans (hρ 2) h')).2, rfl, a, h1.1, h, h'⟩

theorem permute_mem (hσ : σ ∈ M) (ht : t ∈ M) : permute σ t ∈ M := by
  have hd := dom_mem ht
  exact pairSep_mem (by zfdef) (ran_mem hσ) (ran_mem ht)

theorem swap_mem (hκ : κ ∈ M) (hσ : σ ∈ M) : swap κ σ ∈ M :=
  pairSep_mem (by zfdef) hκ hκ

/-- Permutations act on the conditions of the preparation. -/
theorem IsPerm.permute_mem_partials (hσ : IsPerm κ σ) (hσM : σ ∈ M) (hκ : κ ∈ M) (hS : S ∈ M)
    (ht : t ∈ cntPartialFunsIn M κ S) : permute σ t ∈ cntPartialFunsIn M κ S := by
  obtain ⟨h1, h2, h3, h4⟩ := (mem_partials hκ hS).mp ht
  have hp := permute_mem hσM h1
  refine (mem_partials hκ hS).mpr ⟨hp, fun z hz ↦ ?_,
    ⟨fun z ↦ exists_pair_of_mem_permute, fun b x y hx hy ↦ ?_⟩, ?_⟩
  · obtain ⟨b, x, rfl⟩ := exists_pair_of_mem_permute hz
    obtain ⟨a, h, h'⟩ := mem_permute.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hσ.mem_right h, (ZFSet.pair_mem_prod.mp (h2 h')).2⟩
  · obtain ⟨a, h, hx⟩ := mem_permute.mp hx
    obtain ⟨a', h', hy⟩ := mem_permute.mp hy
    obtain rfl := hσ.left a a' b h h'
    exact h3.2 a x y hx hy
  · refine countable_of_rel (dom_mem h1) (dom_mem hp) h4 (R := fun a b ↦ ZFSet.pair a b ∈ σ)
      (by zfdef) (fun b hb ↦ mem_dom_permute.mp hb) fun a _ b _ b' _ ↦ hσ.right a b b'

end Model

section Generic

variable {M : CTM.{u}} {hκ : κ ∈ M.carrier} {hS : S ∈ M.carrier} {H : Set ZFSet.{u}}

/-- **Permutations of the stages preserve genericity.** -/
theorem IsPerm.isGeneric (hσ : IsPerm κ σ) (hσM : σ ∈ M.carrier)
    (hH : IsGeneric (patternForcing M.carrier κ S hκ hS) H) :
    IsGeneric (patternForcing M.carrier κ S hκ hS) (permute σ '' H) := by
  have hm {t : ZFSet.{u}} (ht : t ∈ H) := mem_partials_of_mem hH ht
  have hsub {t : ZFSet.{u}} (ht : t ∈ cntPartialFunsIn M.carrier κ S) : t ⊆ ZFSet.prod κ S :=
    ((mem_partials hκ hS).mp ht).2.1
  have hswap := swap_mem hκ hσM
  have hback {t : ZFSet.{u}} (ht : t ∈ cntPartialFunsIn M.carrier κ S) :
      permute σ (permute (EightModels.swap κ σ) t) = t := by
    have h := hσ.swap.permute_swap (hsub ht)
    rwa [hσ.swap_swap] at h
  have hle {s t : ZFSet.{u}} (h : (patternForcing M.carrier κ S hκ hS).Le s t) :
      (patternForcing M.carrier κ S hκ hS).Le (permute σ s) (permute σ t) := by
    obtain ⟨hs, ht, h⟩ := (patternForcing_le_iff hκ hS).mp h
    exact (patternForcing_le_iff hκ hS).mpr ⟨hσ.permute_mem_partials hσM hκ hS hs,
      hσ.permute_mem_partials hσM hκ hS ht, hσ.almost h⟩
  have hup {s t : ZFSet.{u}} (hs : s ∈ H) (ht : t ∈ cntPartialFunsIn M.carrier κ S)
      (h : Almost (permute σ s) t) : t ∈ permute σ '' H := by
    refine ⟨permute (EightModels.swap κ σ) t, ?_, hback ht⟩
    have h' := hσ.swap.almost h
    rw [hσ.permute_swap (hsub (hm hs))] at h'
    exact mem_of_almost hH hs (hσ.swap.permute_mem_partials hswap hκ hS ht) h'
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ?_⟩
  · rintro _ ⟨t, ht, rfl⟩
    exact patternForcing_P hκ hS ▸ hσ.permute_mem_partials hσM hκ hS (hm ht)
  · have h1 := (patternForcing M.carrier κ S hκ hS).one_mem_P
    have h2 := hσ.permute_mem_partials hσM hκ hS (hm hH.one_mem)
    refine hup hH.one_mem (patternForcing_P hκ hS ▸ h1) ((patternForcing_le_iff hκ hS).mp
      ((patternForcing M.carrier κ S hκ hS).le_one _ ?_)).2.2
    rwa [patternForcing_P]
  · rintro _ t ⟨s, hs, rfl⟩ ht h
    rw [patternForcing_P] at ht
    exact hup hs ht ((patternForcing_le_iff hκ hS).mp h).2.2
  · rintro _ _ ⟨s, hs, rfl⟩ ⟨t, ht, rfl⟩
    obtain ⟨r, hr, h1, h2⟩ := hH.directed hs ht
    exact ⟨_, ⟨r, hr, rfl⟩, hle h1, hle h2⟩
  · intro E hE hEd
    have hP := cntPartialFunsIn_mem hκ hS
    have hperm := definable_permute (M := M.carrier)
    have hF : ZFSet.sep (fun t ↦ ∃ y ∈ E, y = permute σ t) (cntPartialFunsIn M.carrier κ S) ∈
        M.carrier := sep_mem_of_definable (by zfdef [hperm]) hP
    obtain ⟨t, ht, h⟩ := hH.meets_dense _ hF fun p hp ↦ by
      rw [patternForcing_P] at hp
      obtain ⟨e, he, h⟩ := hEd (permute σ p)
        ((patternForcing_P hκ hS).symm ▸ hσ.permute_mem_partials hσM hκ hS hp)
      obtain ⟨he', -, h⟩ := (patternForcing_le_iff hκ hS).mp h
      have h1 := hσ.swap.permute_mem_partials hswap hκ hS he'
      have h2 := hσ.swap.almost h
      rw [hσ.permute_swap (hsub hp)] at h2
      exact ⟨_, ZFSet.mem_sep.mpr ⟨h1, e, he, (hback he').symm⟩,
        (patternForcing_le_iff hκ hS).mpr ⟨h1, hp, h2⟩⟩
    obtain ⟨-, y, hy, rfl⟩ := ZFSet.mem_sep.mp h
    exact ⟨_, ⟨t, ht, rfl⟩, hy⟩

theorem ctm_ext {M N : CTM.{u}} (h : M.carrier = N.carrier) : M = N := by
  cases M
  cases N
  cases h
  rfl

private theorem extend_subset (hσ : IsPerm κ σ) (hσM : σ ∈ M.carrier)
    (hH : IsGeneric (patternForcing M.carrier κ S hκ hS) H) :
    (M.extend _ (hσ.isGeneric hσM hH)).carrier ⊆ (M.extend _ hH).carrier := by
  have hsub : M.carrier ⊆ (M.extend _ hH).carrier := subset_genericExtension _ hH.one_mem
  have hH' := hσ.isGeneric hσM hH
  refine genericExtension_subset_of_mem _ hH'.subset hsub ?_
  have hG : genericSet (patternForcing M.carrier κ S hκ hS) H ∈ (M.extend _ hH).carrier :=
    genericSet_mem_genericExtension _ hH.toIsFilter
  have hP := hsub (cntPartialFunsIn_mem hκ hS)
  have hσW := hsub hσM
  have hperm := definable_permute (M := (M.extend _ hH).carrier)
  convert sep_mem_of_definable (P := fun y ↦
    ∃ t ∈ genericSet (patternForcing M.carrier κ S hκ hS) H, y = permute σ t)
      (by zfdef [hperm]) hP using 1
  ext y
  rw [mem_genericSet hH'.subset, ZFSet.mem_sep]
  constructor
  · rintro ⟨t, ht, rfl⟩
    exact ⟨hσ.permute_mem_partials hσM hκ hS (mem_partials_of_mem hH ht), t,
      (mem_genericSet hH.subset).mpr ht, rfl⟩
  · rintro ⟨-, t, ht, rfl⟩
    exact ⟨t, (mem_genericSet hH.subset).mp ht, rfl⟩

/-- **Permutations of the stages do not change the generic extension.** -/
theorem IsPerm.extend_eq (hσ : IsPerm κ σ) (hσM : σ ∈ M.carrier)
    (hH : IsGeneric (patternForcing M.carrier κ S hκ hS) H) :
    M.extend _ (hσ.isGeneric hσM hH) = M.extend _ hH := by
  refine ctm_ext ((extend_subset hσ hσM hH).antisymm ?_)
  have hH' := hσ.isGeneric hσM hH
  have h := extend_subset hσ.swap (swap_mem hκ hσM) hH'
  have he : permute (EightModels.swap κ σ) '' (permute σ '' H) = H := by
    rw [Set.image_image]
    refine (Set.image_congr fun t ht ↦ ?_).trans (Set.image_id H)
    exact hσ.permute_swap ((mem_partials hκ hS).mp (mem_partials_of_mem hH ht)).2.1
  have key {K : Set ZFSet.{u}} (hK : IsGeneric (patternForcing M.carrier κ S hκ hS) K)
      (hKH : K = H) : (M.extend _ hK).carrier = (M.extend _ hH).carrier := by
    subst hKH
    rfl
  rwa [key _ he] at h

/-- The patterns whose domains consist of fixed points are the same for both generic filters. -/
theorem IsPerm.mem_image_iff (hσ : IsPerm κ σ)
    (hH : IsGeneric (patternForcing M.carrier κ S hκ hS) H)
    (hi : ∀ a ∈ i, ZFSet.pair a a ∈ σ) (ht : dom t ⊆ i) : t ∈ permute σ '' H ↔ t ∈ H := by
  constructor
  · rintro ⟨s, hs, rfl⟩
    have hs' := (mem_partials hκ hS).mp (mem_partials_of_mem hH hs)
    have hd : dom s ⊆ i := fun a ha ↦ by
      obtain ⟨x, hx⟩ := mem_dom.mp ha
      obtain ⟨b, hb⟩ := hσ.total a (ZFSet.pair_mem_prod.mp (hs'.2.1 hx)).1
      have hbi := ht (mem_dom_permute.mpr ⟨a, ha, hb⟩)
      exact hσ.left a b b hb (hi b hbi) ▸ hbi
    rwa [hσ.permute_eq hi hs'.2.2.1 hd]
  · intro h
    exact ⟨t, h, hσ.permute_eq hi
      ((mem_partials hκ hS).mp (mem_partials_of_mem hH h)).2.2.1 ht⟩

end Generic

end TopologyByExample.Forcing.EightModels

end
