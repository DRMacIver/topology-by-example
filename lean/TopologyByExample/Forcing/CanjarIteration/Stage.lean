/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CanjarIteration.Ultrafilter
public import TopologyByExample.Forcing.Examples.DominatingNumberBase

/-!
# The order of a stage

A stage is a σ-centred preorder on ω₁ that adds a set of natural numbers not split by the
model and a sequence of zeros and ones avoiding every nowhere dense tree of the model, and keeps a
given family of functions unbounded. The preorder is obtained from an ultrafilter: a condition is a
stem together with a set of the ultrafilter, and stems are extended by elements of that set.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.CanjarIteration

open TransitiveModel

/-- The properties of the preorder used at a stage. -/
structure Stage (N : Set ZFSet.{u}) (O W Q B R : ZFSet.{u}) : Prop where
  /-- The relation is reflexive. -/
  refl : ∀ ξ ∈ O, ZFSet.pair ξ ξ ∈ R
  /-- The first condition is the largest. -/
  top : ∀ ξ ∈ O, ∀ z ∈ O, z = ∅ → ZFSet.pair ξ z ∈ R
  /-- The relation is transitive. -/
  trans : ∀ ξ ∈ O, ∀ η ∈ O, ∀ ζ ∈ O, ZFSet.pair ξ η ∈ R → ZFSet.pair η ζ ∈ R →
    ZFSet.pair ξ ζ ∈ R
  /-- Conditions of the same colour have a common extension of that colour. -/
  colour : ∃ c ∈ N, (∀ ξ ∈ O, ∃ k ∈ W, ZFSet.pair ξ k ∈ c) ∧ ∀ k ∈ W, ∀ ξ ∈ O, ∀ η ∈ O,
    ZFSet.pair ξ k ∈ c → ZFSet.pair η k ∈ c → ∃ ζ ∈ O, ZFSet.pair ζ k ∈ c ∧
      ZFSet.pair ζ ξ ∈ R ∧ ZFSet.pair ζ η ∈ R
  /-- The family of functions stays unbounded. -/
  keep : ∀ D ∈ N, (∀ ξ ∈ O, ∀ n ∈ W, ∃ η ∈ O, ZFSet.pair η ξ ∈ R ∧ ∃ v ∈ W,
      ZFSet.pair η (ZFSet.pair n v) ∈ D) →
    ∃ ρ ∈ O, ∀ ξ ∈ O, ∀ m ∈ W, ∃ n ∈ W, m ⊆ n ∧ ∃ η ∈ O, ∃ v ∈ W,
      ZFSet.pair η (ZFSet.pair n v) ∈ D ∧ ZFSet.pair ρ (ZFSet.pair n v) ∈ B ∧
        ∃ ζ ∈ O, ZFSet.pair ζ η ∈ R ∧ ZFSet.pair ζ ξ ∈ R
  /-- The conditions build an infinite set not split by the model. -/
  real : ∃ e ∈ N, (∀ ξ ∈ O, ∀ η ∈ O, ZFSet.pair η ξ ∈ R → ∀ a ∈ W, ZFSet.pair ξ a ∈ e →
      ZFSet.pair η a ∈ e) ∧
    (∀ ξ ∈ O, ∀ n ∈ W, ∃ η ∈ O, ZFSet.pair η ξ ∈ R ∧ ∃ a ∈ W, n ⊆ a ∧ ZFSet.pair η a ∈ e) ∧
    ∀ A ∈ N, A ⊆ W → ∀ ξ ∈ O, ∃ η ∈ O, ZFSet.pair η ξ ∈ R ∧ ∃ k ∈ W,
      (∀ ζ ∈ O, ZFSet.pair ζ η ∈ R → ∀ a ∈ W, k ⊆ a → ZFSet.pair ζ a ∈ e → a ∈ A) ∨
      (∀ ζ ∈ O, ZFSet.pair ζ η ∈ R → ∀ a ∈ W, k ⊆ a → ZFSet.pair ζ a ∈ e → ¬ a ∈ A)
  /-- The conditions build a sequence avoiding the nowhere dense trees of the model. -/
  cohen : ∃ c ∈ N, (∀ ξ ∈ O, ∀ η ∈ O, ZFSet.pair η ξ ∈ R → ∀ s ∈ Q, ∀ t ∈ Q,
      ZFSet.pair ξ s ∈ c → ZFSet.pair η t ∈ c → s ⊆ t) ∧
    ∀ T ∈ N, (∀ s ∈ Q, ∃ t ∈ Q, s ⊆ t ∧ ¬ t ∈ T) → ∀ ξ ∈ O, ∃ η ∈ O, ZFSet.pair η ξ ∈ R ∧
      ∃ t ∈ Q, ZFSet.pair η t ∈ c ∧ ¬ t ∈ T

/-- The laws of the extension relation of stems, together with a sequence `K` attached to every
stem, which can be extended without adding numbers. -/
structure StemOrder (S L E r Q K : ZFSet.{u}) : Prop where
  /-- Extension is reflexive. -/
  refl : ∀ s ∈ S, ZFSet.pair s s ∈ L
  /-- Nothing is added in passing from a stem to itself. -/
  none : ∀ s ∈ S, ∀ k ∈ ZFSet.omega, ZFSet.pair s (ZFSet.pair s k) ∉ E
  /-- Every stem extends the root. -/
  root_le : ∀ s ∈ S, ZFSet.pair r s ∈ L
  /-- Extension is transitive. -/
  trans : ∀ s ∈ S, ∀ t ∈ S, ∀ w ∈ S, ZFSet.pair s t ∈ L → ZFSet.pair t w ∈ L →
    ZFSet.pair s w ∈ L
  /-- A number added in two steps is added in one of them. -/
  split : ∀ s ∈ S, ∀ t ∈ S, ∀ w ∈ S, ∀ k ∈ ZFSet.omega, ZFSet.pair s t ∈ L →
    ZFSet.pair t w ∈ L → ZFSet.pair s (ZFSet.pair w k) ∈ E →
      ZFSet.pair s (ZFSet.pair t k) ∈ E ∨ ZFSet.pair t (ZFSet.pair w k) ∈ E
  /-- Numbers are never removed. -/
  mono : ∀ s ∈ S, ∀ t ∈ S, ∀ k ∈ ZFSet.omega, ZFSet.pair s t ∈ L →
    ZFSet.pair r (ZFSet.pair s k) ∈ E → ZFSet.pair r (ZFSet.pair t k) ∈ E
  /-- The attached sequences are extended. -/
  seq_mono : ∀ s ∈ S, ∀ t ∈ S, ZFSet.pair s t ∈ L → ∀ p ∈ Q, ∀ q ∈ Q, ZFSet.pair s p ∈ K →
    ZFSet.pair t q ∈ K → p ⊆ q
  /-- The attached sequence can be moved out of a nowhere dense set without adding numbers. -/
  seq_dense : ∀ T : ZFSet.{u}, (∀ p ∈ Q, ∃ q ∈ Q, p ⊆ q ∧ q ∉ T) → ∀ s ∈ S, ∃ t ∈ S,
    ZFSet.pair s t ∈ L ∧ (∀ k ∈ ZFSet.omega, ZFSet.pair s (ZFSet.pair t k) ∉ E) ∧
    ∃ q ∈ Q, ZFSet.pair t q ∈ K ∧ q ∉ T

variable {N : Set ZFSet.{u}} [TransitiveModel N] {S L E r B Q K U : ZFSet.{u}}

/-- A set of size at most ω₁ is enumerated by ω₁ with a given first element. -/
theorem exists_pointed_enumeration {X x₀ : ZFSet.{u}} (hX : X ∈ N) (hx₀ : x₀ ∈ X)
    (hi : HasInjectionIn N X (aleph1In N)) :
    ∃ e ∈ N, IsSurjection (aleph1In N) X e ∧ ZFSet.pair ∅ x₀ ∈ e := by
  have h1 : aleph1In N ∈ N := aleph1In_mem
  have h0 : (∅ : ZFSet.{u}) ∈ aleph1In N := omega_subset_aleph1In ZFSet.omega_zero
  have h0N : (∅ : ZFSet.{u}) ∈ N := empty_mem N
  have hxN := trans hX hx₀
  have h1X := prod_mem h1 hX
  obtain ⟨g, hg, hgf, hgs⟩ := hasSurjectionIn_of_hasInjectionIn h1X h1
    (ZFSet.pair_mem_prod.mpr ⟨h0, hx₀⟩) (hasInjectionIn_trans h1X (prod_mem h1 h1) h1
      (hasInjectionIn_prod_map h1 hX h1 h1 (hasInjectionIn_refl h1) hi)
      (hasInjectionIn_card_prod_self h1 isCardinalIn_aleph1In omega_subset_aleph1In))
  let e := ZFSet.sep (fun p ↦ ∃ ξ ∈ aleph1In N, ∃ x ∈ X, p = ZFSet.pair ξ x ∧
    ((ξ = ∅ ∧ x = x₀) ∨ (ξ ≠ ∅ ∧ ∃ a ∈ aleph1In N, ZFSet.pair ξ (ZFSet.pair a x) ∈ g)))
    (ZFSet.prod (aleph1In N) X)
  have he {ξ x} : ZFSet.pair ξ x ∈ e ↔ ξ ∈ aleph1In N ∧ x ∈ X ∧
      ((ξ = ∅ ∧ x = x₀) ∨ (ξ ≠ ∅ ∧ ∃ a ∈ aleph1In N, ZFSet.pair ξ (ZFSet.pair a x) ∈ g)) := by
    constructor
    · intro h
      obtain ⟨-, ξ', hξ, x', hx, hp, h⟩ := ZFSet.mem_sep.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      exact ⟨hξ, hx, h⟩
    · rintro ⟨hξ, hx, h⟩
      exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξ, hx⟩, ξ, hξ, x, hx, rfl, h⟩
  refine ⟨e, ?_, ⟨⟨fun p hp ↦ (ZFSet.mem_sep.mp hp).1, fun ξ hξ ↦ ?_⟩, fun x hx ↦ ?_⟩,
    he.mpr ⟨h0, hx₀, .inl ⟨rfl, rfl⟩⟩⟩
  · refine sep_mem' h1X ?_
    definable_terms
  · by_cases hξ0 : ξ = ∅
    · refine ⟨x₀, he.mpr ⟨hξ, hx₀, .inl ⟨hξ0, rfl⟩⟩, fun y hy ↦ ?_⟩
      exact (he.mp hy).2.2.elim (fun h ↦ h.2) (fun h ↦ (h.1 hξ0).elim)
    obtain ⟨p, hp, hu⟩ := hgf.2 ξ hξ
    obtain ⟨a, ha, x, hx, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.pair_mem_prod.mp (hgf.1 hp)).2
    refine ⟨x, he.mpr ⟨hξ, hx, .inr ⟨hξ0, a, ha, hp⟩⟩, fun y hy ↦ ?_⟩
    obtain ⟨-, -, h | ⟨-, b, -, hb⟩⟩ := he.mp hy
    · exact (hξ0 h.1).elim
    · exact (ZFSet.pair_inj.mp (hu _ hb)).2
  · have h01 : (zfNat 1 : ZFSet.{u}) ∈ aleph1In N := omega_subset_aleph1In (zfNat_mem_omega 1)
    obtain ⟨ξ, hξ, h⟩ := hgs _ (ZFSet.pair_mem_prod.mpr ⟨h0, hx⟩)
    obtain ⟨η, hη, h'⟩ := hgs _ (ZFSet.pair_mem_prod.mpr ⟨h01, hx⟩)
    by_cases hξ0 : ξ = ∅
    · refine ⟨η, hη, he.mpr ⟨hη, hx, .inr ⟨fun hη0 ↦ ?_, _, h01, h'⟩⟩⟩
      subst hξ0 hη0
      have := (ZFSet.pair_inj.mp ((isFunction_of_isFunc hgf).2 _ _ _ h h')).1
      exact zfNat_ne_of_ne Nat.zero_ne_one this
    · exact ⟨ξ, hξ, he.mpr ⟨hξ, hx, .inr ⟨hξ0, _, h0, h⟩⟩⟩

omit [TransitiveModel N] in
private theorem Reach.trans (ho : StemOrder S L E r Q K) {s t w A A' : ZFSet.{u}} (hs : s ∈ S)
    (ht : t ∈ S) (hw : w ∈ S) (h : Reach L E s t A) (h' : Reach L E t w A') (hA : A' ⊆ A) :
    Reach L E s w A :=
  ⟨ho.trans s hs t ht w hw h.1 h'.1, fun k hk he ↦
    (ho.split s hs t ht w hw k hk h.1 h'.1 he).elim (h.2 k hk) fun h ↦ hA (h'.2 k hk h)⟩

omit [TransitiveModel N] in
private theorem Reach.refl (ho : StemOrder S L E r Q K) {s A : ZFSet.{u}} (hs : s ∈ S) :
    Reach L E s s A :=
  ⟨ho.refl s hs, fun k hk he ↦ (ho.none s hs k hk he).elim⟩

/-- An ultrafilter preserving the family gives a stage. -/
theorem Preserving.exists_stage (hU : Preserving N (aleph1In N) S L E B U) (hch : CHIn N)
    (hst : Stems N S L E r) (ho : StemOrder S L E r Q K) (hK : K ∈ N) (hQ : Q ∈ N) :
    ∃ R ∈ N, R ⊆ ZFSet.prod (aleph1In N) (aleph1In N) ∧
      Stage N (aleph1In N) ZFSet.omega Q B R := by
  obtain ⟨hS, hL, hE⟩ := And.intro hst.mem (And.intro hst.rel hst.new)
  have hωN : ZFSet.omega.{u} ∈ N := omega_mem
  have hUN := hU.mem
  have h1 : aleph1In N ∈ N := aleph1In_mem
  have hrN := TransitiveModel.trans hS hst.root
  have hP := powersetIn_mem hωN
  have hUP : U ⊆ powersetIn N ZFSet.omega := fun A hA ↦
    (mem_powersetIn hωN).mpr ⟨TransitiveModel.trans hUN hA, hU.subset A hA⟩
  have hSU := prod_mem hS hUN
  have hinj : HasInjectionIn N (ZFSet.prod S U) (aleph1In N) :=
    hasInjectionIn_trans hSU (prod_mem h1 h1) h1 (hasInjectionIn_prod_map hS hUN h1 h1
      (hasInjectionIn_trans hS hωN h1 hst.countable
        (hasInjectionIn_of_subset hωN omega_subset_aleph1In))
      (hasInjectionIn_trans hUN hP h1 (hasInjectionIn_of_subset hUN hUP)
        (hasInjectionIn_of_hasSurjectionIn hP h1 (chIn_iff_hasSurjectionIn.mp hch))))
      (hasInjectionIn_card_prod_self h1 isCardinalIn_aleph1In omega_subset_aleph1In)
  obtain ⟨e, he, ⟨hef, hes⟩, he0⟩ := exists_pointed_enumeration hSU
    (ZFSet.pair_mem_prod.mpr ⟨hst.root, hU.omega⟩) hinj
  let R := ZFSet.sep (fun p ↦ ∃ η ∈ aleph1In N, ∃ ξ ∈ aleph1In N, p = ZFSet.pair η ξ ∧
    ∃ t ∈ S, ∃ A' ∈ U, ∃ s ∈ S, ∃ A ∈ U, ZFSet.pair η (ZFSet.pair t A') ∈ e ∧
      ZFSet.pair ξ (ZFSet.pair s A) ∈ e ∧ Reach L E s t A ∧ A' ⊆ A)
    (ZFSet.prod (aleph1In N) (aleph1In N))
  have hR : R ∈ N := by
    refine sep_mem' (prod_mem h1 h1) ?_
    unfold Reach
    definable_terms
  have hO {ξ s A} (h : ZFSet.pair ξ (ZFSet.pair s A) ∈ e) : ξ ∈ aleph1In N ∧ s ∈ S ∧ A ∈ U := by
    obtain ⟨h₁, h₂⟩ := ZFSet.pair_mem_prod.mp (hef.1 h)
    exact ⟨h₁, ZFSet.pair_mem_prod.mp h₂⟩
  have hget (ξ) (hξ : ξ ∈ aleph1In N) : ∃ s ∈ S, ∃ A ∈ U,
      ZFSet.pair ξ (ZFSet.pair s A) ∈ e := by
    obtain ⟨p, hp, -⟩ := hef.2 ξ hξ
    obtain ⟨s, hs, A, hA, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.pair_mem_prod.mp (hef.1 hp)).2
    exact ⟨s, hs, A, hA, hp⟩
  have hput {s} (hs : s ∈ S) {A} (hA : A ∈ U) : ∃ ξ ∈ aleph1In N,
      ZFSet.pair ξ (ZFSet.pair s A) ∈ e := hes _ (ZFSet.pair_mem_prod.mpr ⟨hs, hA⟩)
  have huniq {ξ s A t A'} (h : ZFSet.pair ξ (ZFSet.pair s A) ∈ e)
      (h' : ZFSet.pair ξ (ZFSet.pair t A') ∈ e) : s = t ∧ A = A' :=
    ZFSet.pair_inj.mp ((isFunction_of_isFunc hef).2 _ _ _ h h')
  have hRiff {η ξ t A' s A} (hη : ZFSet.pair η (ZFSet.pair t A') ∈ e)
      (hξ : ZFSet.pair ξ (ZFSet.pair s A) ∈ e) :
      ZFSet.pair η ξ ∈ R ↔ Reach L E s t A ∧ A' ⊆ A := by
    constructor
    · intro h
      obtain ⟨-, η', _, ξ', _, hp, t', _, B', _, s', _, B, _, h₁, h₂, h⟩ := ZFSet.mem_sep.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      obtain ⟨rfl, rfl⟩ := huniq hη h₁
      obtain ⟨rfl, rfl⟩ := huniq hξ h₂
      exact h
    · intro h
      exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨(hO hη).1, (hO hξ).1⟩, η, (hO hη).1, ξ,
        (hO hξ).1, rfl, t, (hO hη).2.1, A', (hO hη).2.2, s, (hO hξ).2.1, A, (hO hξ).2.2, hη, hξ, h⟩
  have hsubI {A A' : ZFSet.{u}} : A ∩ A' ⊆ A := fun _ h ↦ (ZFSet.mem_inter.mp h).1
  have hsubI' {A A' : ZFSet.{u}} : A ∩ A' ⊆ A' := fun _ h ↦ (ZFSet.mem_inter.mp h).2
  refine ⟨R, hR, fun _ h ↦ (ZFSet.mem_sep.mp h).1, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · intro ξ hξ
    obtain ⟨s, hs, A, hA, h⟩ := hget ξ hξ
    exact (hRiff h h).mpr ⟨Reach.refl ho hs, fun _ h ↦ h⟩
  · rintro ξ hξ _ - rfl
    obtain ⟨s, hs, A, hA, h⟩ := hget ξ hξ
    exact (hRiff h he0).mpr ⟨⟨ho.root_le s hs, fun k hk _ ↦ hk⟩, hU.subset A hA⟩
  · intro ξ hξ η hη ζ hζ h h'
    obtain ⟨s, hs, A, hA, hs'⟩ := hget ξ hξ
    obtain ⟨t, ht, A', hA', ht'⟩ := hget η hη
    obtain ⟨w, hw, A'', hA'', hw'⟩ := hget ζ hζ
    obtain ⟨h₁, h₂⟩ := (hRiff hs' ht').mp h
    obtain ⟨h₃, h₄⟩ := (hRiff ht' hw').mp h'
    exact (hRiff hs' hw').mpr ⟨Reach.trans ho hw ht hs h₃ h₁ h₄, fun _ h ↦ h₄ (h₂ h)⟩
  · obtain ⟨j, hj, hjf, hji⟩ := hst.countable
    refine ⟨ZFSet.sep (fun p ↦ ∃ ξ ∈ aleph1In N, ∃ k ∈ ZFSet.omega, p = ZFSet.pair ξ k ∧
      ∃ s ∈ S, ∃ A ∈ U, ZFSet.pair ξ (ZFSet.pair s A) ∈ e ∧ ZFSet.pair s k ∈ j)
      (ZFSet.prod (aleph1In N) ZFSet.omega), ?_, fun ξ hξ ↦ ?_, fun k hk ξ hξ η hη h h' ↦ ?_⟩
    · refine sep_mem' (prod_mem h1 hωN) ?_
      definable_terms
    · obtain ⟨s, hs, A, hA, h⟩ := hget ξ hξ
      obtain ⟨k, hk, -⟩ := hjf.2 s hs
      have hkω := (ZFSet.pair_mem_prod.mp (hjf.1 hk)).2
      exact ⟨k, hkω, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξ, hkω⟩, ξ, hξ, k, hkω, rfl,
        s, hs, A, hA, h, hk⟩⟩
    · obtain ⟨-, _, _, _, _, hp, s, hs, A, hA, hsA, hsk⟩ := ZFSet.mem_sep.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      obtain ⟨-, _, _, _, _, hp, t, ht, A', hA', htA, htk⟩ := ZFSet.mem_sep.mp h'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      obtain rfl := hji s hs t ht _ hk hsk htk
      obtain ⟨ζ, hζ, hζe⟩ := hput hs (hU.inter A hA A' hA')
      exact ⟨ζ, hζ, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hζ, hk⟩, ζ, hζ, _, hk, rfl, s, hs,
        _, hU.inter A hA A' hA', hζe, hsk⟩, (hRiff hζe hsA).mpr ⟨Reach.refl ho hs, hsubI⟩,
        (hRiff hζe htA).mpr ⟨Reach.refl ho hs, hsubI'⟩⟩
  · intro D hD hdense
    obtain ⟨ρ, hρ, h⟩ := hU.keep (ZFSet.sep (fun p ↦ ∃ s ∈ S, ∃ n ∈ ZFSet.omega,
        ∃ v ∈ ZFSet.omega, p = ZFSet.pair s (ZFSet.pair n v) ∧ ∃ ξ ∈ aleph1In N, ∃ A ∈ U,
          ZFSet.pair ξ (ZFSet.pair s A) ∈ e ∧ ZFSet.pair ξ (ZFSet.pair n v) ∈ D)
        (ZFSet.prod S (ZFSet.prod ZFSet.omega ZFSet.omega))) (by
      refine sep_mem' (prod_mem hS (prod_mem hωN hωN)) ?_
      definable_terms) (by
      intro A hA s hs n hn
      obtain ⟨ξ, hξ, hξe⟩ := hput hs hA
      obtain ⟨η, hη, hηξ, v, hv, hvD⟩ := hdense ξ hξ n hn
      obtain ⟨t, ht, A', hA', hηe⟩ := hget η hη
      exact ⟨t, ht, ((hRiff hηe hξe).mp hηξ).1, v, hv, ZFSet.mem_sep.mpr
        ⟨ZFSet.pair_mem_prod.mpr ⟨ht, ZFSet.pair_mem_prod.mpr ⟨hn, hv⟩⟩, t, ht, n, hn, v, hv, rfl,
          η, hη, A', hA', hηe, hvD⟩⟩)
    refine ⟨ρ, hρ, fun ξ hξ m hm ↦ ?_⟩
    obtain ⟨s, hs, A, hA, hξe⟩ := hget ξ hξ
    obtain ⟨n, hn, hmn, t, ht, hr, v, hv, hvD, hvB⟩ := h A hA s hs m hm
    obtain ⟨-, t', _, n', _, v', _, hp, η, hη, A', hA', hηe, hηD⟩ := ZFSet.mem_sep.mp hvD
    obtain ⟨rfl, hnv⟩ := ZFSet.pair_inj.mp hp
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hnv
    obtain ⟨ζ, hζ, hζe⟩ := hput ht (hU.inter A hA A' hA')
    exact ⟨n, hn, hmn, η, hη, v, hv, hηD, hvB, ζ, hζ,
      (hRiff hζe hηe).mpr ⟨Reach.refl ho ht, hsubI'⟩, (hRiff hζe hξe).mpr ⟨hr, hsubI⟩⟩
  · let f := ZFSet.sep (fun p ↦ ∃ ξ ∈ aleph1In N, ∃ a ∈ ZFSet.omega, p = ZFSet.pair ξ a ∧
      ∃ s ∈ S, ∃ A ∈ U, ZFSet.pair ξ (ZFSet.pair s A) ∈ e ∧ ZFSet.pair r (ZFSet.pair s a) ∈ E)
      (ZFSet.prod (aleph1In N) ZFSet.omega)
    have hf {ξ s A a} (h : ZFSet.pair ξ (ZFSet.pair s A) ∈ e) (ha : a ∈ ZFSet.omega) :
        ZFSet.pair ξ a ∈ f ↔ ZFSet.pair r (ZFSet.pair s a) ∈ E := by
      constructor
      · intro hp
        obtain ⟨-, _, _, _, _, hp, s, hs, A, hA, hsA, hsk⟩ := ZFSet.mem_sep.mp hp
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
        obtain ⟨rfl, rfl⟩ := huniq h hsA
        exact hsk
      · exact fun he ↦ ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨(hO h).1, ha⟩, ξ, (hO h).1, a,
          ha, rfl, s, (hO h).2.1, A, (hO h).2.2, h, he⟩
    refine ⟨f, ?_, ?_, ?_, ?_⟩
    · refine sep_mem' (prod_mem h1 hωN) ?_
      definable_terms
    · intro ξ hξ η hη h a ha hξa
      obtain ⟨s, hs, A, hA, hs'⟩ := hget ξ hξ
      obtain ⟨t, ht, A', hA', ht'⟩ := hget η hη
      exact (hf ht' ha).mpr (ho.mono s hs t ht a ha ((hRiff ht' hs').mp h).1.1
        ((hf hs' ha).mp hξa))
    · intro ξ hξ n hn
      obtain ⟨s, hs, A, hA, hs'⟩ := hget ξ hξ
      obtain ⟨a, ha, hna⟩ := hU.unbounded A hA n hn
      have haω := hU.subset A hA ha
      obtain ⟨t, ht, hst', hnew, hrt⟩ := hst.add s hs a haω
      obtain ⟨η, hη, hηe⟩ := hput ht hA
      exact ⟨η, hη, (hRiff hηe hs').mpr ⟨⟨hst', fun k hk he ↦ hnew k hk he ▸ ha⟩, fun _ h ↦ h⟩, a,
        haω, hna, (hf hηe haω).mpr hrt⟩
    · intro Y hY hYω ξ hξ
      obtain ⟨s, hs, A, hA, hs'⟩ := hget ξ hξ
      obtain ⟨k, hk, hkb⟩ := hst.finite r hst.root s hs (ho.root_le s hs)
      -- Beyond the stem all later elements lie in the second coordinate.
      have hlate {A' η} (hA' : A' ∈ U) (hη : ZFSet.pair η (ZFSet.pair s A') ∈ e) :
          ∀ ζ ∈ aleph1In N, ZFSet.pair ζ η ∈ R → ∀ a ∈ ZFSet.omega, k ⊆ a →
            ZFSet.pair ζ a ∈ f → a ∈ A' := by
        intro ζ hζ hζη a ha hka haf
        obtain ⟨t, ht, A'', _, ht'⟩ := hget ζ hζ
        obtain ⟨hr, -⟩ := (hRiff ht' hη).mp hζη
        rcases ho.split r hst.root s hs t ht a ha (ho.root_le s hs) hr.1
          ((hf ht' ha).mp haf) with h | h
        · exact (ZFSet.mem_irrefl _ (hka (hkb a ha h))).elim
        · exact hr.2 a ha h
      rcases hU.dichotomy Y hY hYω with h | h
      · obtain ⟨η, hη, hηe⟩ := hput hs (hU.inter A hA Y h)
        exact ⟨η, hη, (hRiff hηe hs').mpr ⟨Reach.refl ho hs, hsubI⟩, k, hk, .inl
          fun ζ hζ hr a ha hka haf ↦
            hsubI' (hlate (hU.inter A hA Y h) hηe ζ hζ hr a ha hka haf)⟩
      · obtain ⟨η, hη, hηe⟩ := hput hs (hU.inter A hA _ h)
        exact ⟨η, hη, (hRiff hηe hs').mpr ⟨Reach.refl ho hs, hsubI⟩, k, hk, .inr
          fun ζ hζ hr a ha hka haf ↦ (ZFSet.mem_sdiff.mp
            (hsubI' (hlate (hU.inter A hA _ h) hηe ζ hζ hr a ha hka haf))).2⟩
  · let f := ZFSet.sep (fun p ↦ ∃ ξ ∈ aleph1In N, ∃ q ∈ Q, p = ZFSet.pair ξ q ∧
      ∃ s ∈ S, ∃ A ∈ U, ZFSet.pair ξ (ZFSet.pair s A) ∈ e ∧ ZFSet.pair s q ∈ K)
      (ZFSet.prod (aleph1In N) Q)
    have hf {ξ s A q} (h : ZFSet.pair ξ (ZFSet.pair s A) ∈ e) (hq : q ∈ Q) :
        ZFSet.pair ξ q ∈ f ↔ ZFSet.pair s q ∈ K := by
      constructor
      · intro hp
        obtain ⟨-, _, _, _, _, hp, s, hs, A, hA, hsA, hsk⟩ := ZFSet.mem_sep.mp hp
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
        obtain ⟨rfl, rfl⟩ := huniq h hsA
        exact hsk
      · exact fun he ↦ ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨(hO h).1, hq⟩, ξ, (hO h).1, q,
          hq, rfl, s, (hO h).2.1, A, (hO h).2.2, h, he⟩
    refine ⟨f, ?_, ?_, ?_⟩
    · refine sep_mem' (prod_mem h1 hQ) ?_
      definable_terms
    · intro ξ hξ η hη h p hp q hq hξp hηq
      obtain ⟨s, hs, A, hA, hs'⟩ := hget ξ hξ
      obtain ⟨t, ht, A', hA', ht'⟩ := hget η hη
      exact ho.seq_mono s hs t ht ((hRiff ht' hs').mp h).1.1 p hp q hq ((hf hs' hp).mp hξp)
        ((hf ht' hq).mp hηq)
    · intro T _ hT ξ hξ
      obtain ⟨s, hs, A, hA, hs'⟩ := hget ξ hξ
      obtain ⟨t, ht, hst', hnew, q, hq, htq, hqT⟩ := ho.seq_dense T hT s hs
      obtain ⟨η, hη, hηe⟩ := hput ht hA
      exact ⟨η, hη, (hRiff hηe hs').mpr ⟨⟨hst', fun k hk he ↦ (hnew k hk he).elim⟩,
        fun _ h ↦ h⟩, q, hq, (hf hηe hq).mpr htq, hqT⟩

end TopologyByExample.Forcing.CanjarIteration
