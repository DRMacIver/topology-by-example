/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FreeHechler.Presentation
public import TopologyByExample.Forcing.TreeCentred.Offshoot
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Forcing.FormulaMeta.Tactic

/-!
# Conflicts in the free set order on a tree

The label of a condition consists of its finite stem and a finite bound on
the number of its promises. It rules out adding points from finitely many
chains, indexed by its label. Whenever finitely many conditions introduce
none of these conflicts, the union is a condition extending all of them.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.PnRows

open TransitiveModel TreePoset FreePoset

/-- A free set presentation for a nonempty thin subrelation of a tree order. -/
@[expose] def TreeCopy (V : Set ZFSet.{u}) [TransitiveModel V] (S R z : ZFSet.{u}) : Prop :=
  Book.Presentation V R z ∧ ∃ T ∈ V, ∃ e ∈ V, ∃ a ∈ V, ∃ b ∈ V,
    z = ZFSet.pair (ZFSet.pair T e) (ZFSet.pair a b) ∧ T ≠ ∅ ∧ T ⊆ S

theorem uniform_treeCopy : Uniform.{u} fun V _ ρ ↦ TreeCopy V (ρ 0) (ρ 1) (ρ 2) := by
  unfold TreeCopy
  refine Uniform.and (Book.uniform_presentation.reindex (fun | 0 => 2 | _ => 1)) ?_
  uform_auto

/-- The ground information needed about a condition. -/
@[expose] def Label (V : Set ZFSet.{u}) (z ξ d : ZFSet.{u}) : Prop :=
  ∃ T ∈ V, ∃ e ∈ V, ∃ A ∈ V, ∃ B ∈ V, z = ZFSet.pair (ZFSet.pair T e) (ZFSet.pair A B) ∧
    ∃ s ∈ A, ∃ F ∈ B, ZFSet.pair ξ (ZFSet.pair s F) ∈ e ∧
      ∃ n ∈ ZFSet.omega, d = ZFSet.pair s n ∧ ∃ f ∈ V, ∀ u ∈ F, ∃ i ∈ n, apply f i = u

theorem uniform_label : Uniform.{u} fun V _ ρ ↦ Label V (ρ 0) (ρ 1) (ρ 2) := by
  unfold Label
  uform_auto

/-- The stem of `η` adds to that of `ξ` a point obstructed by a promise
or a predecessor cone of `ξ`. -/
@[expose] def Conflict (V : Set ZFSet.{u}) (z ξ η : ZFSet.{u}) : Prop :=
  ∃ T ∈ V, ∃ e ∈ V, ∃ A ∈ V, ∃ B ∈ V, z = ZFSet.pair (ZFSet.pair T e) (ZFSet.pair A B) ∧
    ∃ s ∈ A, ∃ F ∈ B, ∃ t ∈ A, ∃ H ∈ B, ZFSet.pair ξ (ZFSet.pair s F) ∈ e ∧
      ZFSet.pair η (ZFSet.pair t H) ∈ e ∧ ∃ x ∈ t, x ∉ s ∧
        ((∃ y ∈ s, ZFSet.pair x y ∈ T) ∨ ∃ u ∈ F, x ∈ u)

theorem uniform_conflict : Uniform.{u} fun V _ ρ ↦ Conflict V (ρ 0) (ρ 1) (ρ 2) := by
  unfold Conflict
  uform_auto

variable {V : Set ZFSet.{u}} [TransitiveModel V] {S R z ξ η s t n : ZFSet.{u}}

namespace TreeCopy

theorem destruct (h : TreeCopy V S R z) :
    ∃ T, T ⊆ S ∧ Thin V T ∧ ∃ e ∈ V,
      z = ZFSet.pair (ZFSet.pair T e) (ZFSet.pair (freeParts V T) (promises V T)) ∧
        IsCopy (freeParts V T) (promises V T) R (aleph1In V) e := by
  obtain ⟨⟨T, _, e, he, a, _, b, _, rfl, h⟩, T', _, e', _, a', _, b', _, h', hne, hs⟩ := h
  simp only [ZFSet.pair_inj] at h'
  obtain ⟨⟨rfl, rfl⟩, rfl, rfl⟩ := h'
  rcases h with ⟨h, _⟩ | ⟨_, ht, rfl, rfl, h⟩
  · exact (hne h).elim
  exact ⟨T, hs, ht, e, he, rfl, h⟩

/-- Labels are available even when restricted to ground finite sets. -/
theorem label (h : TreeCopy V S R z) {U : Set ZFSet.{u}} [TransitiveModel U]
    (ho : aleph1In V = aleph1In U) (hξ : ξ ∈ aleph1In V) :
    ∃ d ∈ ZFSet.prod (finSubsetsIn U (aleph1In U)) ZFSet.omega, Label V z ξ d := by
  obtain ⟨T, -, ht, e, he, rfl, hc⟩ := h.destruct
  obtain ⟨s, hs, F, hf, hcode⟩ := hc.total ξ hξ
  obtain ⟨-, hso, hsf, -⟩ := mem_freeParts.mp hs
  obtain ⟨-, -, n, f, hfm, -, hsurj⟩ := (mem_finSubsetsIn (boundedSets_mem ht.mem)).mp hf
  rw [ho] at hso
  have hw := zfNat_mem_omega.{u} n
  refine ⟨_, ZFSet.pair_mem_prod.mpr ⟨mem_finSubsetsIn_of_finite aleph1In_mem hsf hso, hw⟩,
    T, ht.mem, e, he, _, freeParts_mem ht.mem, _, promises_mem ht.mem, rfl,
    s, hs, F, hf, hcode, _, hw, rfl, f, hfm, fun u hu ↦ ?_⟩
  obtain ⟨i, hi, h⟩ := hsurj.2 u hu
  exact ⟨i, hi, apply_eq_of_mem (isFunction_of_isFunc hsurj.1) h⟩

/-- A finite family with no conflicts has a common extension. -/
theorem common (h : TreeCopy V S R z) {ι : Type*} (F : Finset ι) (p : ι → ZFSet.{u})
    (hp : ∀ i ∈ F, p i ∈ aleph1In V)
    (hn : ∀ i ∈ F, ∀ j ∈ F, i ≠ j → ¬ Conflict V z (p i) (p j)) :
    ∃ r ∈ aleph1In V, ∀ i ∈ F, ZFSet.pair r (p i) ∈ R := by
  obtain ⟨T, -, ht, e, he, rfl, hc⟩ := h.destruct
  choose! s hs f hf he' using fun i hi ↦ hc.total _ (hp i hi)
  have hA := freeParts_mem ht.mem
  have hB := promises_mem ht.mem
  have hC := boundedSets_mem ht.mem
  have sm i hi := mem_freeParts.mp (hs i hi)
  have fm i hi := (mem_promises hC).mp (hf i hi)
  have hsf : {x | ∃ i ∈ F, x ∈ s i}.Finite :=
    (F.finite_toSet.biUnion fun i hi ↦ (sm i hi).2.2.1).subset fun x hx ↦ by
      obtain ⟨i, hi, h⟩ := hx
      exact Set.mem_iUnion₂.mpr ⟨i, hi, h⟩
  have hff : {u | ∃ i ∈ F, u ∈ f i}.Finite :=
    (F.finite_toSet.biUnion fun i hi ↦ (fm i hi).2.2).subset fun u hu ↦ by
      obtain ⟨i, hi, h⟩ := hu
      exact Set.mem_iUnion₂.mpr ⟨i, hi, h⟩
  obtain ⟨a, ha, -, ea⟩ := exists_isFiniteIn_of_finite hsf fun x hx ↦ by
    obtain ⟨i, hi, h⟩ := hx
    exact trans (sm i hi).1 h
  obtain ⟨b, hb, -, eb⟩ := exists_isFiniteIn_of_finite hff fun u hu ↦ by
    obtain ⟨i, hi, h⟩ := hu
    exact trans (fm i hi).1 h
  have avoid {i j} (hi : i ∈ F) (hj : j ∈ F) {x} (hx : x ∈ s j) (hnx : x ∉ s i) :
      ¬ ((∃ y ∈ s i, ZFSet.pair x y ∈ T) ∨ ∃ u ∈ f i, x ∈ u) := fun h ↦
    hn i hi j hj (fun e ↦ hnx (e ▸ hx)) ⟨T, ht.mem, e, he, _, hA, _, hB, rfl, _, hs i hi,
      _, hf i hi, _, hs j hj, _, hf j hj, he' i hi, he' j hj, _, hx, hnx, h⟩
  have hsa : a ∈ freeParts V T := by
    refine mem_freeParts.mpr ⟨ha, fun x hx ↦ ?_, hsf.subset fun x hx ↦ (ea x).mp hx,
      fun x hx y hy hxy h ↦ ?_⟩
    · obtain ⟨i, hi, h⟩ := (ea x).mp hx
      exact (sm i hi).2.1 h
    · obtain ⟨i, hi, hy⟩ := (ea y).mp hy
      obtain ⟨j, hj, hx⟩ := (ea x).mp hx
      exact avoid hi hj hx (fun h' ↦ (sm i hi).2.2.2 _ h' _ hy hxy h) (.inl ⟨_, hy, h⟩)
  have hfb : b ∈ promises V T := by
    refine (mem_promises hC).mpr ⟨hb, fun u hu ↦ ?_, hff.subset fun u hu ↦ (eb u).mp hu⟩
    obtain ⟨i, hi, h⟩ := (eb u).mp hu
    exact (fm i hi).2.1 h
  obtain ⟨r, hr, hrc⟩ := hc.surj _ hsa _ hfb
  refine ⟨r, hr, fun i hi ↦ (hc.le_iff _ hr _ (hp i hi) _ hsa _ (hs i hi)
    _ hfb _ (hf i hi) hrc (he' i hi)).mpr ⟨fun x hx ↦ (ea x).mpr ⟨_, hi, hx⟩,
      fun u hu ↦ (eb u).mpr ⟨_, hi, hu⟩, fun x hx hnx u hu hxu ↦ ?_⟩⟩
  obtain ⟨j, hj, hx⟩ := (ea x).mp hx
  exact avoid hi hj hx hnx (.inr ⟨_, hu, hxu⟩)

assert_standard_axioms common

/-- Two predecessors of a node cannot be distinct and incomparable. -/
private theorem not_apart (ht : IsTreeOrder V S) {x y u : ZFSet.{u}}
    (hx : ZFSet.pair x u ∈ S) (hy : ZFSet.pair y u ∈ S) : ¬ Apart S x y := by
  have ho := isOrdinal_aleph1In.mem (ht.lt _ _ hx).2
  intro h
  rcases (ho.mem (ht.lt _ _ hx).1).mem_trichotomous (ho.mem (ht.lt _ _ hy).1) with e | e | e
  exacts [h.2.1 (ht.pred _ _ _ hx hy e), h.1 e, h.2.2 (ht.pred _ _ _ hy hx e)]

/-- The indices for the chains obstructing a condition with label `(s,n)`. -/
abbrev Index (s n : ZFSet.{u}) := {x : ZFSet // x ∈ s} ⊕ {x : ZFSet // x ∈ n}

/-- A fixed finite index set suffices for a chain cover of all the obstructions. -/
theorem chains (h : TreeCopy V S R z) (ho : IsTreeOrder V S)
    (hξ : ξ ∈ aleph1In V) (hξ' : Label V z ξ (ZFSet.pair s n)) :
    ∃ C : Index s n → Set ZFSet.{u}, (∀ i, ∀ x ∈ C i, ∀ y ∈ C i, ¬ Apart S x y) ∧
      ∀ η ∈ aleph1In V, ∀ t n', Label V z η (ZFSet.pair t n') → Conflict V z ξ η →
        ∃ x ∈ t, x ∉ s ∧ ∃ i, x ∈ C i := by
  obtain ⟨T, hts, ht, e, -, rfl, hc⟩ := h.destruct
  obtain ⟨_, _, _, _, _, _, _, _, eq, _, hs, F, hf, he, _, _, e', f, -, hsurj⟩ := hξ'
  simp only [ZFSet.pair_inj] at eq e'
  obtain ⟨⟨rfl, rfl⟩, rfl, rfl⟩ := eq
  obtain ⟨rfl, rfl⟩ := e'
  have uniq {ξ s F t H} (hξ : ξ ∈ aleph1In V)
      (hs : s ∈ freeParts V T) (hf : F ∈ promises V T)
      (ht : t ∈ freeParts V T) (hh : H ∈ promises V T)
      (he : ZFSet.pair ξ (ZFSet.pair s F) ∈ e) (he' : ZFSet.pair ξ (ZFSet.pair t H) ∈ e) :
      s = t ∧ F = H := by
    have h := (hc.le_iff _ hξ _ hξ _ hs _ ht _ hf _ hh he he').mp (hc.refl hξ)
    have h' := (hc.le_iff _ hξ _ hξ _ ht _ hs _ hh _ hf he' he).mp (hc.refl hξ)
    exact ⟨ZFSet.ext fun _ ↦ ⟨fun h₁ ↦ h'.1 h₁, fun h₁ ↦ h.1 h₁⟩,
      ZFSet.ext fun _ ↦ ⟨fun h₁ ↦ h'.2.1 h₁, fun h₁ ↦ h.2.1 h₁⟩⟩
  let C : Index s n → Set ZFSet.{u}
    | .inl y => {x | ZFSet.pair x y.val ∈ T}
    | .inr i => {x | apply f i.val ∈ F ∧ x ∈ apply f i.val}
  refine ⟨C, ?_, fun η hη t n' hl hconf ↦ ?_⟩
  · rintro (y | i) a ha b hb
    · exact not_apart ho (hts ha) (hts hb)
    · have hp := (mem_promises (boundedSets_mem ht.mem)).mp hf
      have hm := mem_boundedSets.mp (hp.2.1 ha.1)
      have hu := upair_mem (trans hm.1 ha.2) (trans hm.1 hb.2)
      obtain ⟨u, -, he⟩ := hm.2.2 {a,b} hu
        (fun _ h ↦ (ZFSet.mem_pair.mp h).elim (· ▸ ha.2) (· ▸ hb.2))
        ((Set.toFinite {a,b}).subset fun x hx ↦ by simpa using hx)
      exact not_apart ho (hts (he a (ZFSet.mem_pair.mpr (.inl rfl))).2)
        (hts (he b (ZFSet.mem_pair.mpr (.inr rfl))).2)
  · obtain ⟨_, _, _, _, _, _, _, _, eq, _, ht', H, hh, he', _, _, e', -⟩ := hl
    simp only [ZFSet.pair_inj] at eq e'
    obtain ⟨⟨rfl, rfl⟩, rfl, rfl⟩ := eq
    obtain ⟨rfl, rfl⟩ := e'
    obtain ⟨_, _, _, _, _, _, _, _, eq, _, h1, _, h2, _, h3, _, h4, h5, h6, x, hx, hy, hz⟩ :=
      hconf
    simp only [ZFSet.pair_inj] at eq
    obtain ⟨⟨rfl, rfl⟩, rfl, rfl⟩ := eq
    obtain ⟨rfl, rfl⟩ := uniq hξ hs hf h1 h2 he h5
    obtain ⟨rfl, rfl⟩ := uniq hη ht' hh h3 h4 he' h6
    refine ⟨x, hx, hy, ?_⟩
    rcases hz with ⟨y, h, hx⟩ | ⟨u, hu, hx⟩
    · exact ⟨.inl ⟨y, h⟩, hx⟩
    obtain ⟨i, hi, rfl⟩ := hsurj u hu
    exact ⟨.inr ⟨i, hi⟩, hu, hx⟩

assert_standard_axioms chains

end TreeCopy

end TopologyByExample.Forcing.PnRows
