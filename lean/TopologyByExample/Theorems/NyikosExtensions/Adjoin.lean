/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CantorCubeSequences
public import TopologyByExample.Theorems.NyikosExtensions.Pairs

/-!
# Adjoining one limit while preserving regularity

Below the splitting number one can thin a sequence so that membership in
every designated outer patch stabilizes. Below the bounding number one may
then choose neighbourhoods along the sequence simultaneously respecting
all these decisions. The unions of shrinking neighbourhoods along tails
define a limit. If there was no cluster point, the new pairs also work at
every old point, since only finitely many rows need to be treated there.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/


open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.Nyikos.Pairs

open CardinalCharacteristics Point Iteration

variable {X : Type} [TopologicalSpace X] [FirstCountableTopology X]
variable {z : Prop} {s : Data X} {v : ℕ → Point X}

/-- Each point has a nested sequence of pairs refining its entire filter. -/
private theorem Good.shrinking (hs : Good z s) {p : Point X} (hp : p ∈ s.1) :
    ∃ B : ℕ → Set X × Set X, (∀ i, B i ∈ s.2) ∧ (∀ i, (B i).1 ∈ p.F) ∧
      (∀ i, (B (i + 1)).2 ⊆ (B i).1) ∧
      ∀ W ∈ p.F, ∀ᶠ i in atTop, (B i).2 ⊆ W := by
  obtain ⟨U, hu⟩ := p.F.exists_antitone_basis
  let R := {m : Set X × Set X | m ∈ s.2 ∧ m.1 ∈ p.F}
  have he (i : ℕ) (m : R) : ∃ m' : R, m'.val.2 ⊆ m.val.1 ∩ U i := by
    obtain ⟨m', h, h', ht⟩ := hs.refine p hp _ (inter_mem m.property.2 (hu.mem i))
    exact ⟨⟨m', h, h'⟩, ht⟩
  choose next hnext using he
  obtain ⟨m, hm, hp', -⟩ := hs.refine p hp univ univ_mem
  let b : ℕ → R := Nat.rec ⟨m, hm, hp'⟩ next
  refine ⟨fun i ↦ (b i).val, fun i ↦ (b i).property.1, fun i ↦ (b i).property.2,
    fun i ↦ (hnext i (b i)).trans inter_subset_left, fun W hw ↦ ?_⟩
  obtain ⟨k, hk⟩ := hu.mem_iff.mp hw
  refine eventually_atTop.mpr ⟨k + 1, ?_⟩
  rintro (_ | j) hj
  · exact (Nat.not_succ_le_zero _ hj).elim
  exact (hnext j (b j)).trans (inter_subset_right.trans
    ((hu.antitone (Nat.le_of_succ_le_succ hj)).trans hk))

/-- Row n gives a sequence of pairs shrinking at v(n). For each old pair,
the rows eventually lie inside its upper set or miss its lower set. -/
private structure Rows (s : Data X) (v : ℕ → Point X) where
  b : ℕ → ℕ → Set X × Set X
  paired : ∀ n i, b n i ∈ s.2
  mem : ∀ n i, (b n i).1 ∈ (v n).F
  next : ∀ n i, (b n (i + 1)).2 ⊆ (b n i).1
  controls : ∀ m ∈ s.2, (∀ᶠ n in atTop, (b n 0).2 ⊆ m.2) ∨
    (∀ᶠ n in atTop, (b n 0).2 ⊆ m.1ᶜ)

private theorem Good.rows (hs : Good z s) (hb : #s.2 < boundingNumber)
    (hv : ∀ n, v n ∈ s.1)
    (hd : ∀ m : s.2, (∀ᶠ n in atTop, m.val.2 ∈ (v n).F) ∨
      (∀ᶠ n in atTop, m.val.2 ∉ (v n).F)) : Nonempty (Rows s v) := by
  classical
  choose A hA hm hn hf using fun n ↦ hs.shrinking (hv n)
  let target (m : s.2) := if ∀ᶠ n in atTop, m.val.2 ∈ (v n).F then m.val.2 else m.val.1ᶜ
  have ht (m : s.2) : ∀ᶠ n in atTop, target m ∈ (v n).F := by
    unfold target
    split_ifs with h
    · exact h
    exact ((hd m).resolve_left h).mono fun n hx ↦
      (hs.safe _ (hv n) _ m.property).resolve_left hx
  obtain ⟨f, h⟩ := eventual_choice hb (fun m n k ↦ (A n k).2 ⊆ target m)
    (fun m ↦ (ht m).mono fun n hx ↦ hf n _ hx)
  refine ⟨⟨fun n i ↦ A n (f n + i), fun n i ↦ hA n _, fun n i ↦ hm n _,
    fun n i ↦ hn n (f n + i), ?_⟩⟩
  intro m hm
  have ht' := h ⟨m, hm⟩
  unfold target at ht'
  split_ifs at ht' with h'
  · exact Or.inl ht'
  exact Or.inr ht'

namespace Rows

variable (r : Rows s v)

include r

/-- Pairs formed by taking unions along increasingly short tails. -/
private def pair (i : ℕ) : Set X × Set X :=
  (⋃ n ≥ i, (r.b n i).1, ⋃ n ≥ i, (r.b n i).2)

omit [FirstCountableTopology X] in
private theorem inner {n i : ℕ} (h : i ≤ n) : (r.b n i).1 ⊆ (r.pair i).1 :=
  fun _ hx ↦ mem_iUnion₂.mpr ⟨n, h, hx⟩

omit [FirstCountableTopology X] in
private theorem outer {n i : ℕ} (h : i ≤ n) : (r.b n i).2 ⊆ (r.pair i).2 :=
  fun _ hx ↦ mem_iUnion₂.mpr ⟨n, h, hx⟩

private theorem sub (hs : Good z s) (i : ℕ) : (r.pair i).1 ⊆ (r.pair i).2 :=
  iUnion₂_subset fun n hn ↦ (hs.sub _ (r.paired n i)).trans (r.outer hn)

omit [FirstCountableTopology X] in
private theorem nested (i : ℕ) : (r.pair (i + 1)).2 ⊆ (r.pair i).1 :=
  iUnion₂_subset fun n hn ↦ (r.next n i).trans (r.inner ((Nat.le_succ i).trans hn))

private theorem open_pair (hs : Good z s) (i : ℕ) :
    IsOpen (r.pair i).1 ∧ IsOpen (r.pair i).2 :=
  ⟨isOpen_iUnion fun n ↦ isOpen_iUnion fun _ ↦ (hs.opens _ (r.paired n i)).1,
    isOpen_iUnion fun n ↦ isOpen_iUnion fun _ ↦ (hs.opens _ (r.paired n i)).2⟩

private theorem nonempty (hs : Good z s) (i : ℕ) : (r.pair i).2.Nonempty :=
  (Filter.nonempty_of_mem (r.mem i i)).mono ((r.inner le_rfl).trans (r.sub hs i))

private theorem row_anti (hs : Good z s) (n : ℕ) : Antitone fun i ↦ (r.b n i).2 :=
  antitone_nat_of_succ_le fun i ↦ (r.next n i).trans (hs.sub _ (r.paired n i))

private theorem exists_point (hs : Good z s) :
    ∃ p : Point X, ∀ U : Set X, U ∈ p.F ↔ ∃ i, (r.pair i).2 ⊆ U :=
  Point.exists_of_nested _ (fun i ↦ (r.open_pair hs i).2) (r.nonempty hs)
    (antitone_nat_of_succ_le fun i ↦ (r.nested i).trans (r.sub hs i))

variable {p : Point X}

/-- Old pairs remain valid at the new limit. -/
private theorem safe_new (hs : Good z s)
    (hp : ∀ U : Set X, U ∈ p.F ↔ ∃ i, (r.pair i).2 ⊆ U)
    {m} (hm : m ∈ s.2) : Safe p m := by
  have h (V : Set X) (he : ∀ᶠ n in atTop, (r.b n 0).2 ⊆ V) : V ∈ p.F := by
    obtain ⟨i, hi⟩ := eventually_atTop.mp he
    exact (hp V).mpr ⟨i, iUnion₂_subset fun n hn ↦
      (r.row_anti hs n (Nat.zero_le i)).trans (hi n hn)⟩
  exact (r.controls m hm).imp (h _) (h _)

private theorem tendsto (hs : Good z s)
    (hp : ∀ U : Set X, U ∈ p.F ↔ ∃ i, (r.pair i).2 ⊆ U) : Tendsto v atTop (𝓝 p) := by
  refine (Point.nhds_basis p).tendsto_right_iff.mpr fun U hu ↦ ?_
  obtain ⟨i, hi⟩ := (hp U).mp hu
  exact eventually_atTop.mpr ⟨i, fun n hn ↦
    mem_of_superset (r.mem n i) ((r.inner hn).trans ((r.sub hs i).trans hi))⟩

/-- Absence of a cluster point ensures that the rows eventually miss
a single neighbourhood of each old point. -/
private theorem avoids (hs : Good z s) (hp : p ∈ s.1) (hn : ¬ MapClusterPt p atTop v) :
    ∃ U ∈ p.F, ∀ᶠ n in atTop, (r.b n 0).2 ⊆ Uᶜ := by
  obtain ⟨W, hw, he⟩ := Point.exists_patch_avoided hn
  obtain ⟨m, hm, hpm, hmw⟩ := hs.refine _ hp _ hw
  refine ⟨m.1, hpm, (r.controls m hm).resolve_left fun h ↦ ?_⟩
  obtain ⟨n, h₁, h₂⟩ := (he.and h).exists
  exact h₁ (mem_of_superset (r.mem n 0) ((hs.sub _ (r.paired n 0)).trans (h₂.trans hmw)))

/-- The new pairs remain valid at the old points. -/
private theorem safe_old (hs : Good z s) (hp : p ∈ s.1)
    (hn : ¬ MapClusterPt p atTop v) (i : ℕ) : Safe p (r.pair i) := by
  refine or_iff_not_imp_left.mpr fun h ↦ ?_
  obtain ⟨U, hu, he⟩ := r.avoids hs hp hn
  obtain ⟨k, hk⟩ := eventually_atTop.mp he
  have hf : (⋂ n ∈ Ico i k, (r.b n i).1ᶜ) ∈ p.F := by
    exact (Filter.biInter_mem (finite_Ico _ _)).mpr fun n hnk ↦
      (hs.safe _ hp _ (r.paired n i)).resolve_left
        fun hw ↦ h (mem_of_superset hw (r.outer hnk.1))
  refine mem_of_superset (inter_mem hu hf) fun x hx hxi ↦ ?_
  obtain ⟨n, hni, hxn⟩ := mem_iUnion₂.mp hxi
  rcases lt_or_ge n k with hnk | hnk
  · exact mem_iInter₂.mp hx.2 n ⟨hni, hnk⟩ hxn
  exact hk n hnk (r.row_anti hs n (Nat.zero_le i) (hs.sub _ (r.paired n i) hxn)) hx.1

private theorem extend (hs : Good z s) (he : ∀ p ∈ s.1, ¬ MapClusterPt p atTop v) :
    ∃ t : Data X, s ≤ t ∧ Good z t ∧ (t.2 \ s.2).Countable ∧
      ∃ p ∈ t.1, Tendsto v atTop (𝓝 p) := by
  obtain ⟨p, hp⟩ := r.exists_point hs
  have hnew (i : ℕ) : (r.pair i).1 ∈ p.F := (hp _).mpr ⟨i + 1, r.nested i⟩
  refine ⟨(insert p s.1, s.2 ∪ range r.pair), ⟨subset_insert _ _, subset_union_left⟩, ?_,
    (countable_range _).mono (fun _ h ↦ h.1.resolve_left h.2),
    p, mem_insert _ _, r.tendsto hs hp⟩
  refine ⟨hs.seed.trans (subset_insert _ _), ?_, ?_, ?_, ?_, ?_⟩
  · rintro m (hm | ⟨i, rfl⟩)
    · exact hs.opens m hm
    exact r.open_pair hs i
  · rintro m (hm | ⟨i, rfl⟩)
    · exact hs.sub m hm
    exact r.sub hs i
  · rintro hz m (hm | ⟨i, rfl⟩)
    · exact hs.diag hz m hm
    exact iUnion_congr fun n ↦ iUnion_congr fun _ ↦ hs.diag hz _ (r.paired n i)
  · rintro q (rfl | hq) U hu
    · obtain ⟨i, hi⟩ := (hp U).mp hu
      exact ⟨_, Or.inr (mem_range_self i), hnew i, hi⟩
    obtain ⟨m, hm, hpm⟩ := hs.refine _ hq _ hu
    exact ⟨_, Or.inl hm, hpm⟩
  · rintro q (rfl | hq) m (hm | ⟨i, rfl⟩)
    · exact r.safe_new hs hp hm
    · exact Or.inl ((hp _).mpr ⟨i, Subset.rfl⟩)
    · exact hs.safe _ hq _ hm
    exact r.safe_old hs hq (he _ hq) i

end Rows

/-- Under 𝔟 = 𝔰 = 𝔠 each small family of pairs can be enlarged to add
a cluster point to any escaping sequence. -/
public theorem canAdvance (hb : boundingNumber = 𝔠) (hs : splittingNumber = 𝔠) :
    CanAdvance (Good (X := X) z) := by
  intro s h hc u hu hn
  let T (m : s.2) : Set ℕ := {n | m.val.2 ∈ (u n).F}
  obtain ⟨φ, hφ, hd⟩ := exists_subsequence_of_lt_splittingNumber T (hc.trans_eq hs.symm)
  obtain ⟨r⟩ := h.rows (v := u ∘ φ) (hc.trans_eq hb.symm) (fun n ↦ hu (φ n)) hd
  obtain ⟨t, ht, hg, hcount, p, hp, hpv⟩ := r.extend h
    (fun p hps hpc ↦ hn p hps (hpc.of_comp hφ.tendsto_atTop))
  exact ⟨t, ht, hg, hcount, p, hp, hpv.mapClusterPt.of_comp hφ.tendsto_atTop⟩

end TopologyByExample.Nyikos.Pairs
