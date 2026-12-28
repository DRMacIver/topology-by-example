/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.NyikosExtensions.Rows

/-!
# Adjoining one limit while preserving complete regularity

Unions of the chosen neighbourhoods along tails form a basis at a new
point. Take suprema of the corresponding functions along tails. They are
one on the next neighbourhood of the new point, and near each old point
each supremum agrees with a finite maximum. Thus the new functions have
limits everywhere, and we can continue the extension.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

open Set Filter Topology TopologicalSpace Cardinal unitInterval

namespace TopologyByExample.Nyikos.Coordinates

open CardinalCharacteristics Point Iteration

/-- The pointwise supremum of a sequence of convergent functions converges
if all sufficiently late functions vanish on a common member of the filter. -/
public theorem exists_limit_iSup {α : Type} {l : Filter α} (f : ℕ → α → I)
    (hf : ∀ n, ∃ y, Tendsto (f n) l (𝓝 y))
    (hz : ∃ k, ∀ᶠ x in l, ∀ n ≥ k, f n x = 0) :
    ∃ y, Tendsto (fun x ↦ ⨆ n, f n x) l (𝓝 y) := by
  have he (a : Finset ℕ) : ∃ y, Tendsto (fun x ↦ a.sup (fun n ↦ f n x)) l (𝓝 y) := by
    induction a using Finset.induction_on with
    | empty => exact ⟨⊥, tendsto_const_nhds⟩
    | @insert n a _ ih =>
      obtain ⟨u, hu⟩ := hf n
      obtain ⟨v, hv⟩ := ih
      simp only [Finset.sup_insert]
      exact ⟨max u v, hu.max hv⟩
  obtain ⟨k, hk⟩ := hz
  obtain ⟨y, hy⟩ := he (Finset.range k)
  refine ⟨y, hy.congr' (hk.mono fun x hx ↦ ?_)⟩
  refine le_antisymm (Finset.sup_le fun n _ ↦ le_iSup (fun n ↦ f n x) n) (iSup_le fun n ↦ ?_)
  by_cases h : n < k
  · exact Finset.le_sup (f := fun n ↦ f n x) (Finset.mem_range.mpr h)
  rw [hx n (le_of_not_gt h)]
  exact unitInterval.nonneg'

variable {X : Type} [TopologicalSpace X] {s : Data X} {v : ℕ → Point X}

namespace Rows

variable (r : Rows s v)

/-- The neighbourhoods of the new point. -/
private def tail (i : ℕ) : Set X := ⋃ n ≥ i, region (r.f n i)

private theorem subset_tail {i n : ℕ} (h : i ≤ n) :
    region (r.f n i) ⊆ r.tail i := fun _ hx ↦ mem_iUnion₂.mpr ⟨n, h, hx⟩

private theorem anti (n : ℕ) : Antitone fun i ↦ region (r.f n i) :=
  antitone_nat_of_succ_le fun i ↦ (region_subset _).trans (r.sub n i)

private theorem exists_point :
    ∃ p : Point X, ∀ U : Set X, U ∈ p.F ↔ ∃ i, r.tail i ⊆ U := by
  apply Point.exists_of_nested
  · exact fun _ ↦ isOpen_iUnion fun _ ↦ isOpen_iUnion fun _ ↦ isOpen_interior
  · exact fun i ↦ (Filter.nonempty_of_mem (r.mem i i)).mono (r.subset_tail le_rfl)
  exact fun _ _ hij ↦ iUnion₂_subset fun n hn ↦
    (r.anti n hij).trans (r.subset_tail (hij.trans hn))

/-- A new coordinate is a pointwise supremum over a tail of old coordinates. -/
private noncomputable def coord (i : ℕ) (x : X) : I :=
  ⨆ n : ℕ, if i ≤ n then r.f n (i + 1) x else 0

private theorem support_coord (i : ℕ) : Function.support (r.coord i) ⊆ r.tail i := by
  intro x h
  by_contra hn
  apply h
  refine le_antisymm (iSup_le fun n ↦ ?_) unitInterval.nonneg'
  split_ifs with hi
  · exact (show r.f n (i + 1) x = 0 from by
      by_contra hx
      exact hn (r.subset_tail hi (r.sub n i hx))).le
  exact le_rfl

private theorem one_coord (i : ℕ) : r.tail (i + 1) ⊆ {x | r.coord i x = 1} := by
  intro x hx
  obtain ⟨n, hn, h⟩ := mem_iUnion₂.mp hx
  have he : r.f n (i + 1) x = 1 := interior_subset h
  refine le_antisymm unitInterval.le_one' ?_
  apply le_iSup_of_le n
  rw [ite_eq_left ((Nat.le_succ i).trans hn), he]

variable {p : Point X}

private theorem tendsto (hp : ∀ U : Set X, U ∈ p.F ↔ ∃ i, r.tail i ⊆ U) :
    Tendsto v atTop (𝓝 p) := by
  refine (Point.nhds_basis p).tendsto_right_iff.mpr fun U hu ↦ ?_
  obtain ⟨i, hi⟩ := (hp U).mp hu
  exact eventually_atTop.mpr ⟨i, fun n hn ↦
    mem_of_superset (r.mem n i) ((r.subset_tail hn).trans hi)⟩

/-- Limit of an old coordinate at the new point. -/
private theorem limit_new (hp : ∀ U : Set X, U ∈ p.F ↔ ∃ i, r.tail i ⊆ U)
    {g} (hg : g ∈ s.2) : ∃ y, Tendsto g p.F (𝓝 y) := by
  obtain ⟨y, hy⟩ := r.controls g hg
  refine ⟨y, fun W hw ↦ ?_⟩
  obtain ⟨i, hi⟩ := eventually_atTop.mp (hy W hw)
  exact (hp _).mpr ⟨i, iUnion₂_subset fun n hn ↦
    (r.anti n (Nat.zero_le i)).trans (hi n hn)⟩

variable [FirstCountableTopology X]

include r

/-- Limit of a new coordinate at an old point. -/
private theorem limit_old (hs : Good s) (h : p ∈ s.1)
    (hn : ¬ MapClusterPt p atTop v) (i : ℕ) : ∃ y, Tendsto (r.coord i) p.F (𝓝 y) := by
  apply exists_limit_iSup (fun n x ↦ if i ≤ n then r.f n (i + 1) x else 0)
  · intro n
    by_cases hi : i ≤ n
    · simp only [ite_eq_left hi]
      exact hs.limits _ h _ (r.old n _)
    simp only [ite_eq_right hi]
    exact ⟨0, tendsto_const_nhds⟩
  obtain ⟨k, hk⟩ := r.locally_finite hs h hn
  refine ⟨k, hk.mono fun x hx n hnk ↦ ?_⟩
  split_ifs
  · by_contra h'
    exact hx n hnk (r.anti n (Nat.zero_le i) (r.sub n i h'))
  exact rfl

private theorem extend (hs : Good s) (he : ∀ q ∈ s.1, ¬ MapClusterPt q atTop v) :
    ∃ t : Data X, s ≤ t ∧ Good t ∧ (t.2 \ s.2).Countable ∧
      ∃ p ∈ t.1, Tendsto v atTop (𝓝 p) := by
  obtain ⟨p, hp⟩ := r.exists_point
  have hnew (i : ℕ) : {x | r.coord i x = 1} ∈ p.F := (hp _).mpr ⟨i + 1, r.one_coord i⟩
  refine ⟨(insert p s.1, s.2 ∪ range r.coord), ⟨subset_insert _ _, subset_union_left⟩, ?_,
    (countable_range _).mono (fun _ h ↦ h.1.resolve_left h.2),
    p, mem_insert _ _, r.tendsto hp⟩
  refine ⟨hs.seed.trans (subset_insert _ _), ?_, ?_⟩
  · rintro q (rfl | hq) U hu
    · obtain ⟨i, hi⟩ := (hp U).mp hu
      exact ⟨_, Or.inr (mem_range_self i), hnew i, (r.support_coord i).trans hi⟩
    obtain ⟨g, hg, hpg⟩ := hs.refine _ hq _ hu
    exact ⟨_, Or.inl hg, hpg⟩
  rintro q (rfl | hq) g (hg | ⟨i, rfl⟩)
  · exact r.limit_new hp hg
  · exact ⟨1, tendsto_const_nhds.congr' (EventuallyEq.symm (hnew i))⟩
  · exact hs.limits _ hq _ hg
  exact r.limit_old hs hq (he _ hq) i

end Rows

/-- Under 𝔟 = 𝔰 = 𝔠 one can adjoin a cluster point to an escaping sequence
at the cost of only countably many new coordinates. -/
public theorem canAdvance [FirstCountableTopology X]
    (hb : boundingNumber = 𝔠) (hs : splittingNumber = 𝔠) :
    CanAdvance (Good (X := X)) := by
  intro s h hc u hu hn
  obtain ⟨φ, hφ, ⟨r⟩⟩ := h.subsequence hc hb hs hu
  obtain ⟨t, ht, hg, hcount, p, hp, hpv⟩ := r.extend h
    (fun p hps hpc ↦ hn p hps (hpc.of_comp hφ.tendsto_atTop))
  exact ⟨t, ht, hg, hcount, p, hp, hpv.mapClusterPt.of_comp hφ.tendsto_atTop⟩

end TopologyByExample.Nyikos.Coordinates
