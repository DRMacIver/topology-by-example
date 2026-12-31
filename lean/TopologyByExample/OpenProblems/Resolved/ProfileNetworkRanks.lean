/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch57To70
import TopologyByExample.Crosswalk.AssertDecl
import Mathlib.Tactic

/-!
# Finite covers of stars in a point-regular cs* network

After deleting any finite list of network members, the star at a point
is still covered by finitely many of the remaining members through it.
This gives a rank on the nontrivial sets of the network. A set has rank
at least `n` if each of its points shares `n` distinct network members
with a single common point. At any point all but finitely many sets through
it have rank at least `n`. Hausdorff separation bounds the rank of any
fixed nontrivial set.

This file was written by Codex (OpenAI's AI model) working under the
direction of David R. MacIver.
-/

open Set Function Topology Filter

namespace TopologyByExample.OpenProblems.Resolved.NetworkRanks

open Opit2Ch57To70

variable {Y : Type} [TopologicalSpace Y] [T2Space Y] {P : Set (Set Y)}

/-- The members of a family through a point. -/
@[expose] public def through (P : Set (Set Y)) (x : Y) : Set (Set Y) :=
  {A ∈ P | x ∈ A}

/-- A point distinct from `x` shares only finitely many members with it. -/
private theorem share_finite (hp : IsPointRegularFamily P) {x y : Y} (h : y ≠ x) :
    {A ∈ through P x | y ∈ A}.Finite := by
  refine (hp x {y}ᶜ isClosed_singleton.isOpen_compl (Ne.symm h)).subset ?_
  exact fun A hA ↦ ⟨hA.1.1, hA.1.2, fun hs ↦ hs hA.2 rfl⟩

/-- A nonconstant sequence avoiding its limit can be captured even after deleting
finitely many members through the limit. -/
public theorem capture (hc : IsCsStarNetwork P) {x : Y} {H : Set (Set Y)}
    (hf : (through P x \ H).Finite) {s : ℕ → Y} (hs : Tendsto s atTop (𝓝 x))
    (hn : ∀ n, s n ≠ x) :
    ∃ A ∈ H, ∃ φ : ℕ → ℕ, StrictMono φ ∧ ∀ i, s (φ i) ∈ A := by
  classical
  let U (A : Set Y) := if h : ∃ y ∈ A, y ≠ x then ({h.choose} : Set Y)ᶜ else univ
  have ho (A : Set Y) : IsOpen (U A) ∧ x ∈ U A := by
    unfold U
    split
    · rename_i h
      exact ⟨isClosed_singleton.isOpen_compl, Ne.symm h.choose_spec.2⟩
    · exact ⟨isOpen_univ, trivial⟩
  obtain ⟨A, φ, ha, hφ, hx, hm, hsub⟩ := hc s x _
    hs (hf.isOpen_biInter fun A _ ↦ (ho A).1) (mem_iInter₂.mpr fun A _ ↦ (ho A).2)
  refine ⟨A, ?_, φ, hφ, hm⟩
  by_contra h
  have hne : ∃ y ∈ A, y ≠ x := ⟨_, hm 0, hn _⟩
  have hU : hne.choose ∈ U A :=
    mem_iInter₂.mp (hsub hne.choose_spec.1) A ⟨⟨ha, hx⟩, h⟩
  simp [U, hne] at hU

/-- Finite star lemma. The subfamily may omit finitely many members through `x`. -/
public theorem finite_star (hp : IsPointRegularFamily P) (hc : IsCsStarNetwork P)
    {x : Y} {H : Set (Set Y)} (hH : H ⊆ through P x) (hf : (through P x \ H).Finite) :
    ∃ F : Set (Set Y), F.Finite ∧ F ⊆ H ∧ ⋃₀ H ⊆ ⋃₀ F := by
  classical
  by_contra h
  have hne : H.Nonempty := by
    by_contra hn
    exact h ⟨H, (not_nonempty_iff_eq_empty.mp hn) ▸ finite_empty, Subset.rfl, Subset.rfl⟩
  obtain ⟨B, hb⟩ := hne
  obtain ⟨s, hs, sep⟩ := exists_seq_of_forall_finset_exists
    (fun y ↦ y ∈ ⋃₀ H ∧ y ≠ x) (fun y z ↦ ∀ A ∈ H, y ∈ A → z ∉ A) (by
      intro T ht
      let F := insert B (⋃ y ∈ (T : Set Y), {A ∈ H | y ∈ A})
      have hfin : F.Finite := by
        apply Set.Finite.insert
        exact T.finite_toSet.biUnion fun y hy ↦
          (share_finite hp (ht y hy).2).subset fun A ha ↦ ⟨hH ha.1, ha.2⟩
      have hsub : F ⊆ H := by
        refine insert_subset hb ?_
        exact iUnion₂_subset fun _ _ _ ha ↦ ha.1
      obtain ⟨z, hz, hn⟩ := not_subset.mp fun ht ↦ h ⟨F, hfin, hsub, ht⟩
      refine ⟨z, ⟨hz, fun he ↦ hn (mem_sUnion.mpr
        ⟨B, mem_insert _ _, he.symm ▸ (hH hb).2⟩)⟩, ?_⟩
      exact fun y hy A ha hya hza ↦ hn (mem_sUnion.mpr
        ⟨A, Or.inr (mem_iUnion₂.mpr ⟨y, hy, ha, hya⟩), hza⟩))
  have hlim : Tendsto s atTop (𝓝 x) := by
    apply tendsto_nhds.mpr
    intro U hu hx
    have hbad : {A ∈ H | ¬ A ⊆ U}.Finite :=
      (hp x U hu hx).subset fun A ha ↦ ⟨(hH ha.1).1, (hH ha.1).2, ha.2⟩
    have hev : ∀ᶠ n : ℕ in atTop, ∀ A ∈ H, ¬ A ⊆ U → s n ∉ A := by
      have ht : ∀ᶠ n : ℕ in atTop, ∀ A ∈ {A ∈ H | ¬ A ⊆ U}, s n ∉ A := by
        refine hbad.eventually_all.mpr ?_
        intro A ha
        by_cases hmem : ∃ m, s m ∈ A
        · obtain ⟨m, hm⟩ := hmem
          exact (eventually_gt_atTop m).mono fun n hmn ↦ sep m n hmn A ha.1 hm
        · exact Eventually.of_forall fun i hi ↦ hmem ⟨i, hi⟩
      exact ht.mono fun _ h A ha hs ↦ h A ⟨ha, hs⟩
    filter_upwards [hev] with n hn
    obtain ⟨A, ha, hm⟩ := (hs n).1
    exact (of_not_not fun hsub ↦ hn A ha hsub hm : A ⊆ U) hm
  obtain ⟨A, ha, φ, hφ, hm⟩ := capture hc hf hlim fun n ↦ (hs n).2
  exact sep _ _ (hφ (Nat.zero_lt_one)) A ha (hm 0) (hm 1)

/-- A witness to rank at least `n` with a specified centre. -/
private def rich (Q : Set (Set Y)) (n : ℕ) (z : Y) (A : Set Y) : Prop :=
  ∀ y ∈ A, ∃ G : Finset (Set Y), n ≤ G.card ∧ ∀ B ∈ G, B ∈ Q ∧ z ∈ B ∧ y ∈ B

/-- All but finitely many members through a point have arbitrarily high prescribed
rank, even if the witnesses must avoid some fixed finite list of sets. -/
private theorem rich_at (hp : IsPointRegularFamily P) (hc : IsCsStarNetwork P)
    (x : Y) (n : ℕ) (E : Set (Set Y)) (he : E.Finite) :
    {A ∈ through P x | ¬ rich (P \ E) n x A}.Finite := by
  classical
  induction n generalizing E with
  | zero =>
    refine finite_empty.subset ?_
    exact fun A hA ↦ (hA.2 fun _ _ ↦ ⟨∅, Nat.zero_le _, by simp⟩).elim
  | succ n ih =>
    let H := through P x \ E
    have hf : (through P x \ H).Finite :=
      he.subset fun _ ha ↦ of_not_not fun hn ↦ ha.2 ⟨ha.1, hn⟩
    obtain ⟨F, hfin, hF, hcov⟩ := finite_star hp hc sdiff_subset hf
    refine (he.union (ih (E ∪ F) (he.union hfin))).subset ?_
    rintro A ⟨ha, hn⟩
    by_cases hA : A ∈ E
    · exact Or.inl hA
    refine Or.inr ⟨ha, fun hr ↦ hn ?_⟩
    intro y hy
    obtain ⟨B, hb, hby⟩ := hcov (mem_sUnion.mpr ⟨A, ⟨ha, hA⟩, hy⟩)
    obtain ⟨G, hg, hmem⟩ := hr y hy
    have hbg : B ∉ G := fun h ↦ (hmem B h).1.2 (Or.inr hb)
    refine ⟨insert B G, by rw [Finset.card_insert_of_notMem hbg]; omega, ?_⟩
    intro C hC
    rcases Finset.mem_insert.mp hC with rfl | h
    · exact ⟨⟨(hF hb).1.1, (hF hb).2⟩, (hF hb).1.2, hby⟩
    · exact ⟨⟨(hmem C h).1.1, fun he ↦ (hmem C h).1.2 (Or.inl he)⟩, (hmem C h).2⟩

/-- The non-singleton network members with rank at least `n`. -/
@[expose] public def high (P : Set (Set Y)) (n : ℕ) : Set (Set Y) :=
  {A ∈ P | A.Nontrivial ∧ ∃ z, ∀ y ∈ A, ∃ G : Finset (Set Y),
    n ≤ G.card ∧ ∀ B ∈ G, B ∈ P ∧ z ∈ B ∧ y ∈ B}

omit [TopologicalSpace Y] [T2Space Y] in
/-- The rank cuts form a decreasing sequence of families. -/
public theorem high_anti (P : Set (Set Y)) : Antitone (high P) := by
  rintro m n h A ⟨ha, hn, z, hz⟩
  refine ⟨ha, hn, z, fun y hy ↦ ?_⟩
  obtain ⟨G, hg, hm⟩ := hz y hy
  exact ⟨G, h.trans hg, hm⟩

/-- At any point, only finitely many members fail a prescribed rank cut. -/
public theorem low_finite (hp : IsPointRegularFamily P) (hc : IsCsStarNetwork P)
    (x : Y) (n : ℕ) : (through P x \ through (high P n) x).Finite := by
  refine ((finite_singleton {x}).union (rich_at hp hc x n ∅ finite_empty)).subset ?_
  rintro A ⟨ha, hn⟩
  by_cases hA : A.Nontrivial
  · refine Or.inr ⟨ha, fun hr ↦ hn ⟨⟨ha.1, hA, x, ?_⟩, ha.2⟩⟩
    simpa [rich] using hr
  · exact Or.inl ((not_nontrivial_iff.mp hA).eq_singleton_of_mem ha.2)

omit [T2Space Y] in
/-- Above the number of exceptions at `a` to being contained in `U`, every
rank witness for any member through `a` must be in `U`. -/
private theorem centers (hp : IsPointRegularFamily P) {a : Y} {U : Set Y}
    (hu : IsOpen U) (ha : a ∈ U) :
    ∀ᶠ n : ℕ in atTop, ∀ (z : Y) (A : Set Y), a ∈ A → rich P n z A → z ∈ U := by
  classical
  have hf := hp a U hu ha
  filter_upwards [eventually_gt_atTop hf.toFinset.card] with n hn z A hA hr
  by_contra hz
  obtain ⟨G, hg, hm⟩ := hr a hA
  apply hn.not_ge
  refine hg.trans (Finset.card_le_card ?_)
  intro B hb
  obtain ⟨hB, hzb, hab⟩ := hm B hb
  exact hf.mem_toFinset.mpr ⟨hB, hab, fun hs ↦ hz (hs hzb)⟩

/-- Hausdorff separation of two points in `A` gives a bound on its rank. -/
public theorem high_bound (hp : IsPointRegularFamily P) (A : Set Y) :
    ∀ᶠ n : ℕ in atTop, A ∉ high P n := by
  by_cases h : A.Nontrivial
  · obtain ⟨a, ha, b, hb, hne⟩ := h
    obtain ⟨U, V, hu, hv, haU, hbV, hd⟩ := t2_separation hne
    filter_upwards [centers hp hu haU, centers hp hv hbV] with n hU hV
    rintro ⟨-, -, z, hz⟩
    exact disjoint_left.mp hd (hU z A ha hz) (hV z A hb hz)
  · exact Eventually.of_forall fun _ hA ↦ h hA.2.1

/-- The data needed to construct the required metrizable space. -/
public structure Covers (Y : Type) [TopologicalSpace Y] where
  /-- The sequence of covers. -/
  Q : ℕ → Set (Set Y)
  /-- It is convenient to include singleton sets. -/
  sing (n : ℕ) (x : Y) : {x} ∈ Q n
  /-- Each point lies in a finite family at a fixed level. -/
  finite (n : ℕ) (x : Y) : (through (Q n) x).Finite
  /-- The stars at a fixed point refine its neighbourhoods. -/
  small (x : Y) (U : Set Y) : IsOpen U → x ∈ U → ∃ n, ⋃₀ through (Q n) x ⊆ U
  /-- A sequence converging to a point is eventually in each given star. -/
  seq (x : Y) (s : ℕ → Y) : Tendsto s atTop (𝓝 x) →
    ∀ n, ∀ᶠ k in atTop, s k ∈ ⋃₀ through (Q n) x

private theorem threshold (hp : IsPointRegularFamily P) (hc : IsCsStarNetwork P)
    (n : ℕ) (x : Y) :
    ∃ t : ℕ, ∀ y ∈ ⋃₀ through (high P n) x,
      ∃ A ∈ through (high P n) x, y ∈ A ∧ A ∉ high P t := by
  obtain ⟨F, hf, hF, hcov⟩ := finite_star hp hc (H := through (high P n) x) (x := x)
    (fun _ h ↦ ⟨h.1.1, h.2⟩) (low_finite hp hc x n)
  have he : ∀ᶠ t : ℕ in atTop, ∀ A ∈ F, A ∉ high P t :=
    hf.eventually_all.mpr fun A _ ↦ high_bound hp A
  obtain ⟨t, ht⟩ := he.exists
  refine ⟨t, fun y hy ↦ ?_⟩
  obtain ⟨A, ha, hyA⟩ := hcov hy
  exact ⟨A, hF ha, hyA, ht A ha⟩

/-- Truncate at a point-dependent upper rank bound. Two points sharing a
high-rank set still share a truncated one, by using the finite cover at the
point with smaller bound. -/
public theorem covers (hp : IsPointRegularFamily P) (hc : IsCsStarNetwork P) :
    Nonempty (Covers Y) := by
  classical
  choose t ht using threshold hp hc
  let cut (n : ℕ) (A : Set Y) := {x ∈ A | A ∉ high P (t n x)}
  let Q (n : ℕ) := cut n '' high P n ∪ range (fun x : Y ↦ {x})
  have hs (n : ℕ) (x : Y) : {x} ∈ Q n := Or.inr ⟨x, rfl⟩
  have keep (n : ℕ) (x y : Y) (hy : y ∈ ⋃₀ through (high P n) x) :
      y ∈ ⋃₀ through (Q n) x := by
    rcases le_total (t n x) (t n y) with h | h
    · obtain ⟨A, ha, hya, hn⟩ := ht n x y hy
      exact mem_sUnion.mpr ⟨_, ⟨Or.inl ⟨A, ha.1, rfl⟩, ha.2, hn⟩,
        hya, fun hA ↦ hn (high_anti P h hA)⟩
    · obtain ⟨A, ha, hya⟩ := hy
      obtain ⟨B, hb, hxb, hn⟩ := ht n y x (mem_sUnion.mpr ⟨A, ⟨ha.1, hya⟩, ha.2⟩)
      exact mem_sUnion.mpr ⟨_, ⟨Or.inl ⟨B, hb.1, rfl⟩, hxb,
        fun hB ↦ hn (high_anti P h hB)⟩, hb.2, hn⟩
  refine ⟨Q, hs, ?_, ?_, ?_⟩
  · intro n x
    refine (((low_finite hp hc x (t n x)).image (cut n)).insert {x}).subset ?_
    rintro B ⟨(⟨A, ha, rfl⟩ | ⟨y, rfl⟩), hx⟩
    · exact Or.inr ⟨A, ⟨⟨ha.1, hx.1⟩, fun h ↦ hx.2 h.1⟩, rfl⟩
    · obtain rfl : x = y := hx
      exact Or.inl rfl
  · intro x U hu hx
    have he : ∀ᶠ n : ℕ in atTop, ∀ A ∈ {A ∈ P | x ∈ A ∧ ¬ A ⊆ U}, A ∉ high P n :=
      (hp x U hu hx).eventually_all.mpr fun A _ ↦ high_bound hp A
    obtain ⟨n, hn⟩ := he.exists
    refine ⟨n, sUnion_subset ?_⟩
    rintro B ⟨(⟨A, ha, rfl⟩ | ⟨y, rfl⟩), h⟩
    · have hsub : A ⊆ U := of_not_not fun he ↦ hn A ⟨ha.1, h.1, he⟩ ha
      exact fun _ hz ↦ hsub hz.1
    · obtain rfl : x = y := h
      exact singleton_subset_iff.mpr hx
  · intro x s hlim n
    by_contra h
    obtain ⟨φ, hφ, hbad⟩ := extraction_of_frequently_atTop (not_eventually.mp h)
    have hne (i : ℕ) : (s ∘ φ) i ≠ x := fun he ↦
      hbad i (mem_sUnion.mpr ⟨_, ⟨hs n x, rfl⟩, he⟩)
    obtain ⟨A, ha, ψ, -, hm⟩ := capture hc (low_finite hp hc x n)
      (hlim.comp hφ.tendsto_atTop) hne
    exact hbad (ψ 0) (keep n x _ (mem_sUnion.mpr ⟨A, ha, hm 0⟩))

end TopologyByExample.OpenProblems.Resolved.NetworkRanks
