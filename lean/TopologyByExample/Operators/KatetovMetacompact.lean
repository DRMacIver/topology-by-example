/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.KatetovExtension
public import TopologyByExample.Theorems.SparseTwin044
import Mathlib.Order.Filter.Ultrafilter.Cardinality
import Mathlib.SetTheory.Cardinal.Continuum

/-!
# Countable metacompactness of Katětov extensions of discrete spaces

Choose disjoint families of free ultrafilters, each of which
contains a point concentrating on any specified infinite set. Covering
a family by an open set then covers almost all original points.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Function
open Cardinal hiding univ

namespace TopologyByExample.KatetovExtension

private theorem choose_free (A : Finset (Ultrafilter ℕ)) :
    ∃ p : Ultrafilter ℕ, (∀ n : ℕ, p ≠ pure n) ∧ ∀ q ∈ A, ∀ g : ℕ → ℕ, q.map g ≠ p := by
  let f (x : A × (ℕ → ℕ)) := x.1.val.map x.2
  let e (n : ℕ) : Ultrafilter ℕ := pure n
  have h : #↥(range f ∪ range e) ≤ 𝔠 := by
    refine (mk_union_le _ _).trans (add_le_of_le aleph0_le_continuum
      (mk_range_le.trans ?_) (mk_range_le.trans ?_))
    · simp only [mk_prod, mk_arrow, mk_nat, lift_id, aleph0_power_aleph0]
      exact mul_le_of_le aleph0_le_continuum
        (mk_le_aleph0.trans aleph0_le_continuum) le_rfl
    · rw [mk_nat]
      exact aleph0_le_continuum
  have hn : range f ∪ range e ≠ univ := by
    intro he
    rw [he, mk_univ, mk_ultrafilter_of_infinite, mk_nat, two_power_aleph0] at h
    exact (cantor 𝔠).not_ge h
  obtain ⟨p, hp⟩ := not_forall.mp (mt eq_univ_iff_forall.mpr hn)
  exact ⟨p, fun n h ↦ hp (.inr ⟨n, h.symm⟩), fun q hq g h ↦ hp (.inl ⟨(⟨q, hq⟩, g), h⟩)⟩

private theorem sequence :
    ∃ p : ℕ → Ultrafilter ℕ, (∀ n k : ℕ, p n ≠ pure k) ∧
      ∀ i j, i < j → ∀ g : ℕ → ℕ, (p i).map g ≠ p j := by
  classical
  choose a ha hb using choose_free
  let A : ℕ → Finset (Ultrafilter ℕ) := Nat.rec ∅ fun _ F ↦ insert (a F) F
  have hm : Monotone A := monotone_nat_of_le_succ fun _ ↦ Finset.subset_insert _ _
  exact ⟨fun n ↦ a (A n), fun n ↦ ha _, fun i j hij ↦
    hb (A j) _ (hm (show i + 1 ≤ j from hij) (Finset.mem_insert_self _ _))⟩

variable {X : Type*} [TopologicalSpace X] [DiscreteTopology X]

private def fromInjection (p : Ultrafilter ℕ) (hp : ∀ n, p ≠ pure n)
    (f : ℕ ↪ X) : KatetovTrace X where
  sets := {U | U ∈ p.map f}
  supported := by
    refine ⟨p.map f, fun U _ hd ↦ ?_, fun U ↦
      ⟨fun h ↦ ⟨isOpen_discrete _, h⟩, fun h ↦ h.2⟩⟩
    rw [show U = univ from eq_univ_iff_forall.mpr fun x ↦
      hd.mem_of_isOpen_singleton (isOpen_discrete _)]
    exact univ_mem
  free := by
    refine fun x ↦ ⟨{x}, isOpen_discrete _, rfl, fun h ↦ ?_⟩
    have hf : (f ⁻¹' {x}).Finite := (subsingleton_singleton.preimage f.injective).finite
    obtain ⟨n, -, he⟩ := Ultrafilter.eq_pure_of_finite_mem hf (Ultrafilter.mem_map.mp h)
    exact hp _ he

private theorem distinct {p q : Ultrafilter ℕ} {hp : ∀ n, p ≠ pure n} {hq : ∀ n, q ≠ pure n}
    {f g : ℕ ↪ X} (h : ∀ a : ℕ → ℕ, p.map a ≠ q) :
    fromInjection p hp f ≠ fromInjection q hq g := by
  intro he
  have hm : p.map f = q.map g := Ultrafilter.ext fun U ↦ Set.ext_iff.mp
    (congrArg KatetovTrace.sets he) U
  obtain ⟨r, hr⟩ := g.injective.hasLeftInverse
  apply h (r ∘ f)
  rw [← Ultrafilter.map_map, hm, Ultrafilter.map_map,
    show r ∘ g = id from funext hr, Ultrafilter.map_id]

private theorem finite_missed {p : Ultrafilter ℕ} {hp : ∀ n, p ≠ pure n}
    {U : Set (KatetovExtension X)} (hu : IsOpen U)
    (h : ∀ f : ℕ ↪ X, added (fromInjection p hp f) ∈ U) :
    (base ⁻¹' U)ᶜ.Finite := by
  by_contra hn
  let e := Set.Infinite.natEmbedding _ hn
  let f : ℕ ↪ X := ⟨fun n ↦ (e n).val, Subtype.val_injective.comp e.injective⟩
  have hm : base ⁻¹' U ∈ p.map f := hu.2 _ (h f)
  obtain ⟨n, h⟩ := Filter.nonempty_of_mem (Ultrafilter.mem_map.mp hm)
  exact (e n).property h

/-- If a discrete space has countably metacompact Katětov extension, then the
original space must be countable. -/
theorem countable_of_discrete_of_countablyMetacompact
    [CountablyMetacompactSpace (KatetovExtension X)] : Countable X := by
  obtain ⟨p, hp, he⟩ := sequence
  let F (n : ℕ) := {z : KatetovExtension X | ∃ m ≥ n, ∃ f : ℕ ↪ X,
    added (fromInjection (p m) (hp m) f) = z}
  have hc (n : ℕ) : IsClosed (F n) := by
    apply isClosed_of_subset_discrete_closed _ discrete_remainder closed_discrete_remainder.1
    rintro _ ⟨m, -, f, rfl⟩ ⟨x, hx⟩
    cases hx
  have hm : Antitone F := by
    rintro i j hij _ ⟨m, hj, hf⟩
    exact ⟨m, hij.trans hj, hf⟩
  have hi : ⋂ n, F n = ∅ := by
    apply eq_empty_iff_forall_notMem.mpr
    intro z hz
    obtain ⟨i, -, f, hf⟩ := mem_iInter.mp hz 0
    obtain ⟨j, hij, g, hg⟩ := mem_iInter.mp hz (i + 1)
    exact distinct (he i j hij) (added.inj (hf.trans hg.symm))
  obtain ⟨U, hu, hs, he⟩ :=
    exists_open_supersets_of_countablyMetacompactSpace F hc hm hi
  have hf (n : ℕ) : (base ⁻¹' U n)ᶜ.Finite :=
    finite_missed (p := p n) (hp := hp n) (hu n) fun f ↦ hs n ⟨n, le_rfl, f, rfl⟩
  apply countable_univ_iff.mp
  refine (countable_iUnion fun n ↦ (hf n).countable).mono ?_
  intro x _
  by_contra hx
  have ha : base x ∈ ⋂ n, U n :=
    mem_iInter.mpr fun n ↦ by_contra fun hn ↦ hx (mem_iUnion.mpr ⟨n, hn⟩)
  exact he.subset ha

end TopologyByExample.KatetovExtension
