/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch01To17
import Mathlib.Tactic

/-!
# Detecting a closed sequential fan from a k-network

A compact set meeting only finitely many branches at a time makes a
family of disjoint sequences with a common limit into a closed copy of
the sequential fan in a Hausdorff k-space. Such sequences arise from
failure to find finite unions that are sequential neighborhoods.

This file was written by Codex (OpenAI's AI model) working under the
direction of David R. MacIver.
-/

open Set Topology TopologicalSpace Filter Function

namespace TopologyByExample.OpenProblems.Resolved.FanK

open Opit2Ch01To17

variable {X : Type} [TopologicalSpace X]

/-- A closed copy of the countable sequential fan. -/
@[expose] public def HasFan (X : Type) [TopologicalSpace X] : Prop :=
  ∃ e : Option (ℕ × ℕ) → X,
    @IsClosedEmbedding (Option (ℕ × ℕ)) X (seqFanTopology ℕ) _ e

section Embedding

local instance : TopologicalSpace (Option (ℕ × ℕ)) := seqFanTopology ℕ

private def branch (n k : ℕ) : Option (ℕ × ℕ) := some (n, k)

private theorem converges (n : ℕ) : Tendsto (branch n) atTop (𝓝 none) := by
  apply tendsto_nhds_generateFrom_iff.mpr
  rintro U (⟨p, rfl⟩ | ⟨f, rfl⟩) h
  · cases h
  · filter_upwards [eventually_ge_atTop (f n)] with m hm
    exact Or.inr ⟨n, m, hm, rfl⟩

private theorem cont {e : Option (ℕ × ℕ) → X}
    (h : ∀ n, Tendsto (e ∘ branch n) atTop (𝓝 (e none))) : Continuous e := by
  apply continuous_def.mpr
  intro V hv
  rw [isOpen_iff_forall_mem_open]
  rintro (_ | p) hx
  · choose f hf using fun n ↦ eventually_atTop.mp ((h n).eventually_mem (hv.mem_nhds hx))
    let U : Set (Option (ℕ × ℕ)) := {none} ∪ {x | ∃ i k, f i ≤ k ∧ x = some (i, k)}
    refine ⟨U, ?_, isOpen_generateFrom_of_mem (Or.inr ⟨f, rfl⟩), Or.inl rfl⟩
    rintro x (rfl | ⟨i, k, hk, rfl⟩)
    · exact hx
    · exact hf i k hk
  · exact ⟨{some p}, singleton_subset_iff.mpr hx,
      isOpen_generateFrom_of_mem (Or.inl ⟨p, rfl⟩), rfl⟩


private theorem hasFan [T2Space X] (hk : IsKSpace X) (x : X) (s : ℕ → ℕ → X)
    (hi : Injective (uncurry s)) (hn : ∀ n m, s n m ≠ x)
    (ht : ∀ n, Tendsto (s n) atTop (𝓝 x))
    (hf : ∀ K : Set X, IsCompact K → {n | ∃ m, s n m ∈ K}.Finite) :
    HasFan X := by
  let e : Option (ℕ × ℕ) → X := fun q ↦ q.elim x (uncurry s)
  have he : Continuous e := cont fun n ↦ ht n
  refine ⟨e, IsClosedEmbedding.of_continuous_injective_isClosedMap he ?_ ?_⟩
  · rintro (_ | p) (_ | q) h
    · rfl
    · exact (hn q.1 q.2 h.symm).elim
    · exact (hn p.1 p.2 h).elim
    · exact congrArg some (hi h)
  · intro A ha
    apply hk
    intro K hK
    let F := {n | ∃ m, s n m ∈ K}
    let C (n : ℕ) := e '' (insert none (range (branch n)) ∩ A)
    have hc (n : ℕ) : IsClosed (C n) :=
      (((converges n).isCompact_insert_range.inter_right ha).image he).isClosed
    have hclosed := ((hf K hK).insert 0).isClosed_biUnion (fun n _ ↦ hc n)
    have heq : (Subtype.val : K → X) ⁻¹' (e '' A) =
        Subtype.val ⁻¹' ⋃ n ∈ insert 0 F, C n := by
      ext z
      constructor
      · rintro ⟨(_ | ⟨n, k⟩), hA, he⟩
        · exact mem_iUnion₂.mpr ⟨0, mem_insert _ _, none, ⟨Or.inl rfl, hA⟩, he⟩
        · have hm : s n k ∈ K := (show s n k = z.val from he).symm ▸ z.property
          exact mem_iUnion₂.mpr ⟨n, Or.inr ⟨k, hm⟩,
            _, ⟨Or.inr (mem_range_self k), hA⟩, he⟩
      · intro h
        obtain ⟨n, -, y, hy, he⟩ := mem_iUnion₂.mp h
        exact ⟨y, hy.2, he⟩
    rw [heq]
    exact hclosed.preimage continuous_subtypeVal

end Embedding

omit [TopologicalSpace X] in
/-- Exhaust a countable set by finite subsets. -/
public theorem exhaust {S : Set X} (hs : S.Countable) :
    ∃ F : ℕ → Set X, (∀ n, (F n).Finite ∧ F n ⊆ S) ∧
      ∀ a ∈ S, ∀ᶠ n in atTop, a ∈ F n := by
  rcases S.eq_empty_or_nonempty with he | hn
  · subst S
    exact ⟨fun _ ↦ ∅, by simp⟩
  obtain ⟨g, rfl⟩ := hs.exists_eq_range hn
  refine ⟨fun n ↦ g '' Iic n, fun n ↦
    ⟨(finite_Iic n).image g, image_subset_range _ _⟩, ?_⟩
  rintro a ⟨m, rfl⟩
  exact (eventually_ge_atTop m).mono fun n hn ↦ ⟨m, hn, rfl⟩

omit [TopologicalSpace X] in
/-- Choose distinct representatives in a countable list of infinite sets. -/
private theorem representatives (T : ℕ → Set X) (ht : ∀ i, (T i).Infinite) :
    ∃ f : ℕ → X, Injective f ∧ ∀ i, f i ∈ T i := by
  choose c hc he using fun i (g : Fin i → X) ↦ (ht i).exists_notMem_finite (finite_range g)
  let step := fun (i : ℕ) (g : ∀ j, j < i → X) ↦ c i (fun j ↦ g j j.isLt)
  let f : ℕ → X := fun i ↦ Nat.strongRecOn i step
  have h (i : ℕ) : f i = c i (fun j ↦ f j) := Nat.strongRecOn_eq step i
  have hne {i j : ℕ} (hij : i < j) : f j ≠ f i := by
    rw [h j]
    exact fun heq ↦ he j (fun k ↦ f k) ⟨⟨i, hij⟩, heq.symm⟩
  refine ⟨f, ?_, fun i ↦ (h i).symm ▸ hc i _⟩
  intro i j h
  rcases lt_trichotomy i j with hl | e | hg
  · exact (hne hl h.symm).elim
  · exact e
  · exact (hne hg h).elim

/-- A sequential neighborhood. -/
@[expose] public def Near (x : X) (U : Set X) : Prop :=
  ∀ s : ℕ → X, Tendsto s atTop (𝓝 x) → ∀ᶠ n in atTop, s n ∈ U

/-- A sequential neighborhood contains its point. -/
public theorem Near.mem {x : X} {U : Set X} (h : Near x U) : x ∈ U :=
  (h (fun _ ↦ x) tendsto_const_nhds).exists.choose_spec

/-- At each branch choose a subsequence with disjoint range, also avoiding
an initial segment of a countable list of closed sets missing the limit. -/
private theorem thin [T1Space X] (x : X) (s : ℕ → ℕ → X)
    (ht : ∀ n, Tendsto (s n) atTop (𝓝 x)) (hn : ∀ n m, s n m ≠ x)
    {R : Set (Set X)} (hr : R.Countable) (hc : ∀ A ∈ R, IsClosed A ∧ x ∉ A) :
    ∃ u : ℕ → ℕ → X, Injective (uncurry u) ∧
      (∀ n, range (u n) ⊆ range (s n)) ∧ (∀ n, Tendsto (u n) atTop (𝓝 x)) ∧
      ∀ A ∈ R, ∀ᶠ n in atTop, ∀ k, u n k ∉ A := by
  obtain ⟨F, hf, hev⟩ := exhaust hr
  let T (n k : ℕ) := (s n '' Ici k) \ ⋃₀ F n
  have hi (n k : ℕ) : (T n k).Infinite := by
    intro h
    have hclosed := h.isClosed.union
      ((hf n).1.isClosed_sUnion fun A ha ↦ (hc A ((hf n).2 ha)).1)
    have hx : x ∉ T n k ∪ ⋃₀ F n := by
      rintro (⟨⟨m, -, he⟩, -⟩ | ⟨A, ha, hx⟩)
      · exact hn n m he
      · exact (hc A ((hf n).2 ha)).2 hx
    obtain ⟨m, hm, hmk⟩ := (((ht n).eventually_mem
      (hclosed.isOpen_compl.mem_nhds hx)).and (eventually_ge_atTop k)).exists
    exact hm (or_iff_not_imp_right.mpr fun he ↦ ⟨⟨m, hmk, rfl⟩, he⟩)
  obtain ⟨f, hfi, hfm⟩ := representatives _ (fun i ↦ hi i.unpair.1 i.unpair.2)
  let u := fun n k ↦ f (Nat.pair n k)
  have hmem (n k : ℕ) : u n k ∈ T n k := by simpa [u] using hfm (Nat.pair n k)
  refine ⟨u, ?_, ?_, ?_, ?_⟩
  · rintro ⟨n, k⟩ ⟨m, l⟩ h
    have he := congrArg Nat.unpair (hfi (show f (Nat.pair n k) = f (Nat.pair m l) from h))
    simpa using he
  · rintro n _ ⟨m, rfl⟩
    exact image_subset_range _ _ (hmem n m).1
  · intro n
    refine tendsto_nhds.mpr fun V hv hx ↦ ?_
    obtain ⟨N, hN⟩ := eventually_atTop.mp ((ht n).eventually_mem (hv.mem_nhds hx))
    filter_upwards [eventually_ge_atTop N] with k hk
    obtain ⟨m, hm, he⟩ := (hmem n k).1
    rw [mem_preimage, ← he]
    exact hN m (le_trans hk hm)
  · exact fun A ha ↦ (hev A ha).mono fun n hn k h ↦ (hmem n k).2 ⟨A, hn, h⟩

/-- If the network does not give finite sequential neighborhoods, there is
a closed copy of the countable sequential fan. -/
public theorem finite_near [T1Space X] [RegularSpace X] (hk : IsKSpace X)
    (hnf : ¬ HasFan X) {P : Set (Set X)} (hp : IsKNetworkFamily P)
    (hc : ∀ A ∈ P, IsClosed A) (hct : ∀ x : X, {A ∈ P | x ∈ A}.Countable)
    {x : X} {U : Set X} (hu : IsOpen U) (hx : x ∈ U) :
    ∃ F : Set (Set X), F.Finite ∧ F ⊆ {A ∈ P | x ∈ A ∧ A ⊆ U} ∧ Near x (⋃₀ F) := by
  classical
  let Q := {A ∈ P | x ∈ A ∧ A ⊆ U}
  have hq : Q.Countable := by
    apply (hct x).mono
    exact fun _ h ↦ ⟨h.1, h.2.1⟩
  obtain ⟨F, hf, hev⟩ := exhaust hq
  obtain ⟨G, hg, hxg, hsub⟩ := hp {x} U isCompact_singleton hu (singleton_subset_iff.mpr hx)
  obtain ⟨B, hb, hxb⟩ := mem_iUnion₂.mp (hxg (mem_singleton x))
  have hbq : B ∈ Q := ⟨hg B hb, hxb, fun y hy ↦ hsub (mem_iUnion₂.mpr ⟨B, hb, hy⟩)⟩
  obtain ⟨V, hv, hclosed, hvu⟩ := exists_mem_nhds_isClosed_subset (hu.mem_nhds hx)
  by_contra h
  have bad (n : ℕ) : ∃ s : ℕ → X, Tendsto s atTop (𝓝 x) ∧
      ∀ m, s m ∈ V ∧ s m ≠ x ∧ s m ∉ ⋃₀ F n := by
    have hnot : ¬ Near x (⋃₀ insert B (F n)) :=
      fun hn ↦ h ⟨_, (hf n).1.insert B, insert_subset hbq (hf n).2, hn⟩
    unfold Near at hnot
    push Not at hnot
    obtain ⟨s, hs, hfreq⟩ := hnot
    obtain ⟨φ, hφ, hm⟩ := extraction_of_frequently_atTop
      (hfreq.and_eventually (hs.eventually_mem hv))
    refine ⟨s ∘ φ, hs.comp hφ.tendsto_atTop, fun m ↦ ⟨(hm m).2, ?_, ?_⟩⟩
    · exact fun he ↦ (hm m).1 ⟨B, mem_insert _ _, (show s (φ m) = x from he).symm ▸ hxb⟩
    · rintro ⟨A, ha, hA⟩
      exact (hm m).1 ⟨A, Or.inr ha, hA⟩
  choose s ht hs using bad
  let R := {A ∈ P | x ∉ A ∧ ∃ n m, s n m ∈ A}
  have hr : R.Countable := by
    refine (countable_iUnion fun n ↦ countable_iUnion fun m ↦ (hct (s n m))).mono ?_
    rintro A ⟨ha, -, n, m, hA⟩
    exact mem_iUnion₂.mpr ⟨n, m, ha, hA⟩
  obtain ⟨u, hi, hsub, hu', hout⟩ := thin x s ht (fun n m ↦ (hs n m).2.1) hr
    (fun A ha ↦ ⟨hc A ha.1, ha.2.1⟩)
  have hV (n k : ℕ) : u n k ∈ V ∧ u n k ≠ x ∧ u n k ∉ ⋃₀ F n := by
    obtain ⟨m, he⟩ := hsub n (mem_range_self k)
    rw [← he]
    exact hs n m
  apply hnf
  refine hasFan hk x u hi (fun n k ↦ (hV n k).2.1) hu' ?_
  intro K hK
  obtain ⟨L, hl, hcov, hlU⟩ := hp (K ∩ V) U (hK.inter_right hclosed) hu
    (inter_subset_right.trans hvu)
  have hev' : ∀ᶠ n in atTop, ∀ A ∈ L, ∀ k, u n k ∉ A := by
    refine eventually_all_finset L |>.mpr ?_
    intro A ha
    by_cases hA : x ∈ A
    · have ht : A ∈ Q := ⟨hl _ ha, hA, fun y hy ↦ hlU (mem_iUnion₂.mpr ⟨A, ha, hy⟩)⟩
      exact (hev A ht).mono fun n hn k hk ↦ (hV n k).2.2 ⟨A, hn, hk⟩
    by_cases he : ∃ n m, s n m ∈ A
    · exact hout A ⟨hl _ ha, hA, he⟩
    refine Eventually.of_forall fun n k hk ↦ ?_
    obtain ⟨m, hm⟩ := hsub n (mem_range_self k)
    exact he ⟨n, m, hm.symm ▸ hk⟩
  obtain ⟨N, hN⟩ := eventually_atTop.mp hev'
  refine (finite_Iio N).subset ?_
  rintro n ⟨k, hk⟩
  obtain ⟨A, ha, hA⟩ := mem_iUnion₂.mp (hcov ⟨hk, (hV n k).1⟩)
  exact lt_of_not_ge fun h ↦ hN n h A ha k hA

/-- A closed k-network with only countably many members meeting each
compact set makes a k-space sequential. -/
public theorem open_of_near [T2Space X] (hk : IsKSpace X)
    {P : Set (Set X)} (hp : IsKNetworkFamily P) (hc : ∀ A ∈ P, IsClosed A)
    (hct : ∀ K : Set X, IsCompact K → {A ∈ P | (A ∩ K).Nonempty}.Countable)
    {U : Set X} (hU : ∀ x ∈ U, Near x U) : IsOpen U := by
  classical
  apply isClosed_compl_iff.mp
  apply hk
  intro K hK
  have hclosed : IsClosed (K ∩ Uᶜ) := by
    apply isClosed_of_closure_subset
    intro x hx
    have hxK := closure_minimal inter_subset_left hK.isClosed hx
    refine ⟨hxK, fun hxU ↦ ?_⟩
    let Q := {A ∈ P | x ∉ A ∧ (A ∩ K).Nonempty}
    have hq : Q.Countable := by
      apply (hct K hK).mono
      exact fun _ ha ↦ ⟨ha.1, ha.2.2⟩
    obtain ⟨F, hf, hev⟩ := exhaust hq
    have step (n : ℕ) : ∃ y ∈ K ∩ Uᶜ, y ∉ ⋃₀ F n := by
      have ho := ((hf n).1.isClosed_sUnion fun A h ↦ (hc _ ((hf n).2 h).1)).isOpen_compl
      have hn : x ∉ ⋃₀ F n := by
        rintro ⟨A, ha, hx⟩
        exact ((hf n).2 ha).2.1 hx
      obtain ⟨y, hy, h⟩ := mem_closure_iff.mp hx _ ho hn
      exact ⟨y, h, hy⟩
    choose s hs hs' using step
    have ht : Tendsto s atTop (𝓝 x) := by
      refine tendsto_nhds.mpr ?_
      intro V hv hx
      obtain ⟨L, hl, hcov, hlx⟩ := hp (K ∩ Vᶜ) {x}ᶜ (hK.inter_right hv.isClosed_compl)
        isClosed_singleton.isOpen_compl (fun y h he ↦ h.2 ((show y = x from he).symm ▸ hx))
      have havoid : ∀ᶠ n in atTop, ∀ A ∈ L, s n ∉ A := by
        refine (eventually_all_finset L).mpr ?_
        intro A ha
        by_cases he : (A ∩ K).Nonempty
        · have hxA : x ∉ A := fun h ↦ hlx (mem_iUnion₂.mpr ⟨A, ha, h⟩) rfl
          exact (hev A ⟨hl A ha, hxA, he⟩).mono fun n hn h ↦ hs' n ⟨A, hn, h⟩
        · exact Eventually.of_forall fun n h ↦ he ⟨_, h, (hs n).1⟩
      filter_upwards [havoid] with n hn
      by_contra he
      obtain ⟨A, ha, h⟩ := mem_iUnion₂.mp (hcov ⟨(hs n).1, he⟩)
      exact hn A ha h
    obtain ⟨n, hn⟩ := (hU x hxU s ht).exists
    exact (hs n).2 hn
  have he : (Subtype.val : K → X) ⁻¹' Uᶜ = Subtype.val ⁻¹' (K ∩ Uᶜ) := by
    ext y
    exact ⟨fun h ↦ ⟨y.property, h⟩, fun h ↦ h.2⟩
  rw [he]
  exact hclosed.preimage continuous_subtypeVal

end TopologyByExample.OpenProblems.Resolved.FanK
