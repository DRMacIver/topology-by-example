/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch57To70
import TopologyByExample.OpenProblems.Resolved.SmallChains
import Mathlib.Topology.Compactness.CountablyCompact

/-!
# Closed images of `Σ*`-spaces

Let `X` be a Hausdorff `Σ*`-space and let `f : X → Y` be a closed continuous map onto a Hausdorff
space. Then for all `y` outside a `σ`-closed discrete subset of `Y` every closed discrete subset of
`f⁻¹(y)` is countable. This answers Question 8 of Chapter 68 (S. Lin) of *Open Problems in Topology
II*.

Let the families `P n` be hereditarily closure-preserving and let `D n` be the set of all `y` such
that `f⁻¹(y)` meets infinitely many members of `P n`. The main point is that `D n` is `σ`-closed
discrete. This is shown by induction on the cardinality of the subsets of `D n`. A subset of
cardinality `μ` is covered by a chain of smaller sets that also contain members of the families and
are closed under suitable operations; a counting argument shows that a point of `D n` that enters
the chain at some stage lies in the image of a member of a family that enters at the same stage.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Filter Topology TopologicalSpace Function Cardinal

namespace TopologyByExample.OpenProblems.Resolved.StarImages

open Opit2Ch57To70

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]

/-- All subsets of the set are closed. -/
private def AllClosed (A : Set Y) : Prop := ∀ B ⊆ A, IsClosed B

/-- The set is covered by countably many sets all of whose subsets are closed. -/
private def Sigma (A : Set Y) : Prop := ∃ D : ℕ → Set Y, A ⊆ ⋃ n, D n ∧ ∀ n, AllClosed (D n)

private theorem finite_of_isCountablyCompact {K B : Set Y} (hK : IsCountablyCompact K)
    (hBK : B ⊆ K) (hB : AllClosed B) : B.Finite := by
  by_contra hinf
  obtain ⟨a, -, ha⟩ := hK.exists_accPt_of_infinite hBK hinf
  rw [accPt_iff_clusterPt, inf_principal, ← mem_closure_iff_clusterPt] at ha
  have h : IsClosed ({a}ᶜ ∩ B) := hB _ inter_subset_right
  rw [h.closure_eq] at ha
  exact ha.1 rfl

private theorem isClosed_of_hcp {P : Set (Set X)} (hP : IsHereditarilyClosurePreserving P)
    (H : Set X → Set X) (hH : ∀ A ∈ P, H A ⊆ A) (hc : ∀ A ∈ P, IsClosed (H A)) :
    IsClosed (⋃ A ∈ P, H A) := by
  have h := hP (fun A ↦ H A.val) (fun A ↦ hH A.val A.property) univ
  have h1 : (⋃ A ∈ P, H A) = ⋃ A ∈ (Set.univ : Set P), H A.val := by
    ext x
    simp
  rw [h1, ← closure_eq_iff_isClosed, h]
  exact iUnion₂_congr fun A _ ↦ (hc A.val A.property).closure_eq

/-- Images of hereditarily closure-preserving families. -/
private theorem isClosed_image {P : Set (Set X)} (hP : IsHereditarilyClosurePreserving P)
    (hPc : ∀ A ∈ P, IsClosed A) {f : X → Y} (hf : Continuous f) (hfc : IsClosedMap f)
    (H : Set X → Set Y) (hH : ∀ A ∈ P, H A ⊆ f '' A) (hc : ∀ A ∈ P, IsClosed (H A)) :
    IsClosed (⋃ A ∈ P, H A) := by
  have h := hfc _ (isClosed_of_hcp hP (fun A ↦ A ∩ f ⁻¹' H A) (fun A _ ↦ inter_subset_left)
    fun A hA ↦ (hPc A hA).inter ((hc A hA).preimage hf))
  convert h using 1
  rw [image_iUnion₂]
  refine iUnion₂_congr fun A hA ↦ ?_
  rw [image_inter_preimage, inter_eq_right.mpr (hH A hA)]

section Images

variable (P : ℕ → Set (Set X)) (f : X → Y)

/-- The points whose fibres meet infinitely many members of the `n`-th family. -/
private def bad (n : ℕ) : Set Y := {y | {A ∈ P n | y ∈ f '' A}.Infinite}

variable {P f}

private theorem isClosed_of_injective [T1Space Y]
    (hP : ∀ n, (∀ A ∈ P n, IsClosed A) ∧ IsHereditarilyClosurePreserving (P n))
    (hf : Continuous f) (hfc : IsClosedMap f) {n : ℕ} {T : Set Y} (A : Y → Set X)
    (hA : ∀ y ∈ T, A y ∈ P n ∧ y ∈ f '' A y) (hAi : InjOn A T) : IsClosed T := by
  have h := isClosed_image (hP n).2 (hP n).1 hf hfc (fun B ↦ {y ∈ T | A y = B})
    (by
      rintro _ - y ⟨hy, rfl⟩
      exact (hA y hy).2)
    fun B _ ↦ Set.Subsingleton.isClosed fun y hy z hz ↦ hAi hy.1 hz.1 (hy.2.trans hz.2.symm)
  convert h using 1
  ext y
  constructor
  · exact fun hy ↦ mem_iUnion₂.mpr ⟨A y, (hA y hy).1, hy, rfl⟩
  · intro hy
    obtain ⟨_, -, h, -⟩ := mem_iUnion₂.mp hy
    exact h

private theorem finite_inter_bad [T1Space Y]
    (hP : ∀ n, (∀ A ∈ P n, IsClosed A) ∧ IsHereditarilyClosurePreserving (P n))
    (hf : Continuous f) (hfc : IsClosedMap f) {n : ℕ} {K : Set Y} (hK : IsCountablyCompact K) :
    (K ∩ bad P f n).Finite := by
  classical
  by_contra hinf
  let y := Set.Infinite.natEmbedding _ hinf
  obtain ⟨z, hz, hzr⟩ := exists_seq_of_forall_finset_exists
    (fun p : ℕ × Set X ↦ p.2 ∈ P n ∧ (y p.1).val ∈ f '' p.2) (fun p q ↦ p.1 < q.1 ∧ p.2 ≠ q.2)
    fun s _ ↦ by
      obtain ⟨A, hA, hAs⟩ := (show Set.Infinite _ from (y (s.sup Prod.fst + 1)).property.2)
        |>.exists_notMem_finset (s.image Prod.snd)
      refine ⟨(s.sup Prod.fst + 1, A), hA, fun p hp ↦
        ⟨Nat.lt_succ_of_le (Finset.le_sup (f := Prod.fst) hp), fun h ↦ hAs ?_⟩⟩
      exact Finset.mem_image.mpr ⟨p, hp, h⟩
  have h1 : StrictMono fun k ↦ (z k).1 := fun k l h ↦ (hzr k l h).1
  have h2 : Injective fun k ↦ (z k).2 := by
    intro k l hkl
    rcases lt_trichotomy k l with h | h | h
    · exact absurd hkl (hzr k l h).2
    · exact h
    · exact absurd hkl.symm (hzr l k h).2
  let u (k : ℕ) : Y := (y (z k).1).val
  have hu : Injective u := Subtype.val_injective.comp (y.injective.comp h1.injective)
  refine infinite_range_of_injective hu (finite_of_isCountablyCompact hK ?_ fun B hB ↦ ?_)
  · rintro _ ⟨k, rfl⟩
    exact (y _).property.1
  · have hinv (k : ℕ) : invFun u (u k) = k := leftInverse_invFun hu k
    refine isClosed_of_injective hP hf hfc (n := n) (fun w ↦ (z (invFun u w)).2) ?_ ?_
    · intro w hw
      obtain ⟨k, rfl⟩ := hB hw
      rw [hinv]
      exact hz k
    · intro w hw w' hw' h
      obtain ⟨k, rfl⟩ := hB hw
      obtain ⟨l, rfl⟩ := hB hw'
      have h3 := h2 h
      rw [hinv, hinv] at h3
      rw [h3]

/-- A set of pairs of points and of members of the families is closed if with two members of the
families it contains the common points of their images in `bad P f n`, whenever these are only
finitely many. -/
private def Adequate (P : ℕ → Set (Set X)) (f : X → Y) (n : ℕ) (M : Set (Y ⊕ ℕ × Set X)) : Prop :=
  ∀ a b, .inr a ∈ M → .inr b ∈ M → (f '' a.2 ∩ f '' b.2 ∩ bad P f n).Finite →
    ∀ y ∈ f '' a.2 ∩ f '' b.2 ∩ bad P f n, .inl y ∈ M

private theorem exists_notMem [T1Space Y] {𝒦 : Set (Set X)} (h𝒦 : ⋃₀ 𝒦 = Set.univ)
    (hK : ∀ K ∈ 𝒦, IsClosed K ∧ CountablyCompactSpace K)
    (hnet : ∀ K ∈ 𝒦, ∀ U : Set X, IsOpen U → K ⊆ U → ∃ A ∈ ⋃ n, P n, K ⊆ A ∧ A ⊆ U)
    (hP : ∀ n, (∀ A ∈ P n, IsClosed A) ∧ IsHereditarilyClosurePreserving (P n))
    (hf : Continuous f) (hfc : IsClosedMap f) (hfs : Surjective f) {n : ℕ}
    {M : Set (Y ⊕ ℕ × Set X)} (hM : Adequate P f n M) {r : Y} (hr : r ∈ bad P f n)
    (hrM : .inl r ∉ M) : ∃ m, ∃ A ∈ P m, r ∈ f '' A ∧ .inr (m, A) ∉ M := by
  classical
  by_contra! hcon
  obtain ⟨x, rfl⟩ := hfs r
  obtain ⟨K, hKmem, hxK⟩ : ∃ K ∈ 𝒦, x ∈ K := by
    have : x ∈ ⋃₀ 𝒦 := h𝒦 ▸ mem_univ _
    exact this
  have hfin : (f '' K ∩ bad P f n).Finite := finite_inter_bad hP hf hfc
    ((isCountablyCompact_iff_countablyCompactSpace.mpr (hK K hKmem).2).image hf)
  let R := Set.Infinite.natEmbedding _ hr
  have hR (m : ℕ) : (R m).val ∈ P n ∧ f x ∈ f '' (R m).val := (R m).property
  have hp (m : ℕ) (A : Set X) : ∃ p, A ∈ P m → f x ∈ f '' A →
      p ∈ f '' A ∩ f '' (R m).val ∩ bad P f n ∧ p ∉ f '' K := by
    by_cases h : A ∈ P m ∧ f x ∈ f '' A
    · have hinf : (f '' A ∩ f '' (R m).val ∩ bad P f n).Infinite := fun h' ↦
        hrM (hM (m, A) (n, (R m).val) (hcon m A h.1 h.2) (hcon n _ (hR m).1 (hR m).2) h' _
          ⟨⟨h.2, (hR m).2⟩, hr⟩)
      obtain ⟨p, hp, hpn⟩ := (hinf.sdiff hfin).nonempty
      exact ⟨p, fun _ _ ↦ ⟨hp, fun h ↦ hpn ⟨h, hp.2⟩⟩⟩
    · exact ⟨f x, fun h1 h2 ↦ absurd ⟨h1, h2⟩ h⟩
  choose p hp using hp
  let S (m : ℕ) : Set Y := ⋃ A ∈ P m, {y | f x ∈ f '' A ∧ y = p m A}
  have hS (m : ℕ) : IsClosed (S m) := by
    refine isClosed_image (hP m).2 (hP m).1 hf hfc _ ?_ fun A _ ↦
      Set.Subsingleton.isClosed fun y hy z hz ↦ hy.2.trans hz.2.symm
    rintro A hA _ ⟨h, rfl⟩
    exact (hp m A hA h).1.1.1
  have hSm {m : ℕ} {y : Y} (hy : y ∈ S m) : y ∈ f '' (R m).val ∧ y ∉ f '' K := by
    obtain ⟨A, hA, h, rfl⟩ := mem_iUnion₂.mp hy
    exact ⟨(hp m A hA h).1.1.2, (hp m A hA h).2⟩
  have hU : IsClosed (⋃ B ∈ P n, {y | ∃ m, B = (R m).val ∧ y ∈ S m}) := by
    refine isClosed_image (hP n).2 (hP n).1 hf hfc _ ?_ fun B _ ↦ ?_
    · rintro B - y ⟨m, rfl, hy⟩
      exact (hSm hy).1
    · by_cases hB : ∃ m, B = (R m).val
      · obtain ⟨m, rfl⟩ := hB
        convert hS m using 1
        ext y
        constructor
        · rintro ⟨l, hl, hy⟩
          rw [R.injective (Subtype.ext hl)]
          exact hy
        · exact fun hy ↦ ⟨m, rfl, hy⟩
      · exact Set.Subsingleton.isClosed fun y ⟨m, hm, _⟩ ↦ absurd ⟨m, hm⟩ hB
  obtain ⟨A, hA, hKA, hAU⟩ := hnet K hKmem _ (hU.preimage hf).isOpen_compl (by
    intro w hw h
    obtain ⟨_, -, m, -, hy⟩ := mem_iUnion₂.mp h
    exact (hSm hy).2 ⟨w, hw, rfl⟩)
  obtain ⟨m, hm⟩ := mem_iUnion.mp hA
  have hxA : f x ∈ f '' A := ⟨x, hKA hxK, rfl⟩
  obtain ⟨w, hw, hwp⟩ := (hp m A hm hxA).1.1.1
  refine hAU hw (mem_iUnion₂.mpr ⟨(R m).val, (hR m).1, m, rfl, ?_⟩)
  exact mem_iUnion₂.mpr ⟨A, hm, hxA, hwp⟩

private theorem Sigma.empty : Sigma (∅ : Set Y) :=
  ⟨fun _ ↦ ∅, empty_subset _, fun _ _ hB ↦ subset_empty_iff.mp hB ▸ isClosed_empty⟩

private theorem sigma_iUnion {ι : Type} [Countable ι] {A : ι → Set Y} (h : ∀ i, Sigma (A i)) :
    Sigma (⋃ i, A i) := by
  rcases isEmpty_or_nonempty ι with hι | hι
  · rw [iUnion_of_empty]
    exact Sigma.empty
  choose D hAD hD using h
  obtain ⟨φ, hφ⟩ := exists_surjective_nat (ι × ℕ)
  refine ⟨fun n ↦ D (φ n).1 (φ n).2, iUnion_subset fun i y hy ↦ ?_, fun n ↦ hD _ _⟩
  obtain ⟨n, hn⟩ := mem_iUnion.mp (hAD i hy)
  obtain ⟨m, hm⟩ := hφ (i, n)
  refine mem_iUnion.mpr ⟨m, ?_⟩
  rw [hm]
  exact hn

private theorem sigma_of_countable [T1Space Y] {A : Set Y} (hA : A.Countable) : Sigma A := by
  have := hA.to_subtype
  have h := sigma_iUnion (A := fun a : A ↦ ({a.val} : Set Y)) fun a ↦
    ⟨fun _ ↦ {a.val}, subset_iUnion (fun _ : ℕ ↦ ({a.val} : Set Y)) 0,
      fun _ B hB ↦ (subsingleton_singleton.anti hB).isClosed⟩
  rwa [iUnion_of_singleton_coe] at h

private theorem sigma_bad [T1Space Y] {𝒦 : Set (Set X)} (h𝒦 : ⋃₀ 𝒦 = Set.univ)
    (hK : ∀ K ∈ 𝒦, IsClosed K ∧ CountablyCompactSpace K)
    (hnet : ∀ K ∈ 𝒦, ∀ U : Set X, IsOpen U → K ⊆ U → ∃ A ∈ ⋃ n, P n, K ⊆ A ∧ A ⊆ U)
    (hP : ∀ n, (∀ A ∈ P n, IsClosed A) ∧ IsHereditarilyClosurePreserving (P n))
    (hf : Continuous f) (hfc : IsClosedMap f) (hfs : Surjective f) (n : ℕ) (μ : Cardinal.{0}) :
    ∀ A ⊆ bad P f n, #A = μ → Sigma A := by
  classical
  induction μ using WellFoundedLT.induction with
  | ind μ ih =>
  intro A hA hAμ
  rcases le_or_gt #A ℵ₀ with hc | hc
  · exact sigma_of_countable (le_aleph0_iff_set_countable.mp hc)
  -- a member of the families outside the given set
  let U := Y ⊕ ℕ × Set X
  have hq (M : Set U) (a : U) : ∃ q : U, ∀ r, a = .inl r →
      (∃ m, ∃ A ∈ P m, r ∈ f '' A ∧ .inr (m, A) ∉ M) →
      ∃ m, ∃ A ∈ P m, r ∈ f '' A ∧ .inr (m, A) ∉ M ∧ q = .inr (m, A) := by
    rcases a with r | a
    · by_cases h : ∃ m, ∃ A ∈ P m, r ∈ f '' A ∧ .inr (m, A) ∉ M
      · obtain ⟨m, A, h1, h2, h3⟩ := h
        refine ⟨.inr (m, A), ?_⟩
        intro r' hr' _
        cases hr'
        exact ⟨m, A, h1, h2, h3, rfl⟩
      · refine ⟨.inl r, ?_⟩
        intro r' hr' h'
        cases hr'
        exact absurd h' h
    · exact ⟨.inr a, fun r h ↦ by cases h⟩
  choose q hq using hq
  let G (a b : U) : Set U := {u | ∃ c d, a = .inr c ∧ b = .inr d ∧
    (f '' c.2 ∩ f '' d.2 ∩ bad P f n).Finite ∧ u ∈ .inl '' (f '' c.2 ∩ f '' d.2 ∩ bad P f n)}
  have hG (a b : U) : (G a b).Countable := by
    by_cases h : ∃ c d, a = .inr c ∧ b = .inr d ∧ (f '' c.2 ∩ f '' d.2 ∩ bad P f n).Finite
    · obtain ⟨c, d, rfl, rfl, h⟩ := h
      refine (h.image Sum.inl).countable.mono ?_
      rintro u ⟨c', d', hc, hd, -, hu⟩
      cases hc
      cases hd
      exact hu
    · refine countable_empty.mono ?_
      rintro u ⟨c, d, hc, hd, h', -⟩
      exact h ⟨c, d, hc, hd, h'⟩
  have hAc : #(Sum.inl '' A : Set U) = #A := mk_image_eq Sum.inl_injective
  obtain ⟨C, _, _, M, hM, hMc, hAM, hMF⟩ := exists_chain (fun S a b ↦ insert (q S a) (G a b))
    (fun S a b ↦ (hG a b).insert _) (Sum.inl '' A : Set U) (hAc ▸ hc)
  let B (i : C) : Set U := ⋃ j : Iio i, M j
  have hB (i : C) : Adequate P f n (B i) := by
    intro a b ha hb hfin y hy
    obtain ⟨j, hj⟩ := mem_iUnion.mp ha
    obtain ⟨k, hk⟩ := mem_iUnion.mp hb
    refine mem_iUnion.mpr ⟨⟨max j.val k.val, max_lt j.property k.property⟩, ?_⟩
    exact hMF _ _ (hM (le_max_left _ _) hj) _ (hM (le_max_right _ _) hk)
      (.inr ⟨a, b, rfl, rfl, hfin, y, hy, rfl⟩)
  -- the stage of a point
  have hst (r : A) : ∃ i, .inl r.val ∈ M i ∧ .inl r.val ∉ B i := by
    have hne : {i | .inl r.val ∈ M i}.Nonempty := mem_iUnion.mp (hAM ⟨r.val, r.property, rfl⟩)
    refine ⟨wellFounded_lt.min _ hne, wellFounded_lt.min_mem _ hne, fun h ↦ ?_⟩
    obtain ⟨j, hj⟩ := mem_iUnion.mp h
    exact wellFounded_lt.not_lt_min _ (show j.val ∈ {i | .inl r.val ∈ M i} from hj) j.property
  choose i hiM hiB using hst
  have huniq {u : U} {j k : C} (hj : u ∈ M j ∧ u ∉ B j) (hk : u ∈ M k ∧ u ∉ B k) : j = k := by
    rcases lt_trichotomy j k with h | h | h
    · exact absurd (mem_iUnion.mpr ⟨⟨j, h⟩, hj.1⟩) hk.2
    · exact h
    · exact absurd (mem_iUnion.mpr ⟨⟨k, h⟩, hk.1⟩) hj.2
  have hQ (r : A) : ∃ m, ∃ Q ∈ P m, r.val ∈ f '' Q ∧ .inr (m, Q) ∈ M (i r) ∧
      .inr (m, Q) ∉ B (i r) := by
    obtain ⟨m, Q, h1, h2, h3, h4⟩ := hq (B (i r)) (.inl r.val) r.val rfl
      (exists_notMem h𝒦 hK hnet hP hf hfc hfs (hB _) (hA r.property) (hiB r))
    refine ⟨m, Q, h1, h2, ?_, h3⟩
    rw [← h4]
    exact hMF _ _ (hiM r) _ (hiM r) (mem_insert _ _)
  choose m Q hQP hrQ hQM hQB using hQ
  -- the points of each stage
  have hlev (j : C) : Sigma {y | ∃ r : A, r.val = y ∧ i r = j} := by
    refine ih _ ?_ _ ?_ rfl
    · refine lt_of_le_of_lt ?_ ((hMc j).trans_eq (hAc.trans hAμ))
      rw [← mk_image_eq (f := (Sum.inl : Y → U)) Sum.inl_injective]
      refine mk_le_mk_of_subset ?_
      rintro _ ⟨_, ⟨r, rfl, rfl⟩, rfl⟩
      exact hiM r
    · rintro _ ⟨r, rfl, -⟩
      exact hA r.property
  choose D hAD hD using hlev
  have hk (r : A) : ∃ k, r.val ∈ D (i r) k := mem_iUnion.mp (hAD (i r) ⟨r, rfl, rfl⟩)
  choose k hk using hk
  have hA' : A ⊆ ⋃ p : ℕ × ℕ, {y | ∃ r : A, r.val = y ∧ m r = p.1 ∧ k r = p.2} :=
    fun y hy ↦ mem_iUnion.mpr ⟨(m ⟨y, hy⟩, k ⟨y, hy⟩), ⟨y, hy⟩, rfl, rfl, rfl⟩
  obtain ⟨E, hE, hEc⟩ := sigma_iUnion (A := fun p : ℕ × ℕ ↦
    {y | ∃ r : A, r.val = y ∧ m r = p.1 ∧ k r = p.2}) fun p ↦
      ⟨fun _ ↦ _, subset_iUnion (fun _ : ℕ ↦ _) 0, fun _ B' hB' ↦ by
        have h := isClosed_image (hP p.1).2 (hP p.1).1 hf hfc
          (fun Q' ↦ {y | y ∈ B' ∧ ∃ r : A, r.val = y ∧ m r = p.1 ∧ k r = p.2 ∧ Q r = Q'})
          (by
            rintro _ - _ ⟨-, r, rfl, -, -, rfl⟩
            exact hrQ r)
          (fun Q' _ ↦ by
            by_cases hne : ∃ r : A, m r = p.1 ∧ k r = p.2 ∧ Q r = Q'
            · obtain ⟨r, hr1, hr2, rfl⟩ := hne
              refine hD (i r) p.2 _ ?_
              rintro _ ⟨-, s, rfl, hs1, hs2, hs3⟩
              have h1 : i s = i r := huniq (u := .inr (m r, Q r))
                (by rw [hr1, ← hs1, ← hs3]; exact ⟨hQM s, hQB s⟩) ⟨hQM r, hQB r⟩
              rw [← h1, ← hs2]
              exact hk s
            · exact Set.Subsingleton.isClosed fun _ ⟨_, r, _, h⟩ ↦ absurd ⟨r, h⟩ hne)
        convert h using 1
        ext y
        constructor
        · intro hy
          obtain ⟨r, rfl, h1, h2⟩ := hB' hy
          exact mem_iUnion₂.mpr ⟨Q r, h1 ▸ hQP r, hy, r, rfl, h1, h2, rfl⟩
        · intro hy
          obtain ⟨_, -, h, -⟩ := mem_iUnion₂.mp hy
          exact h⟩
  exact ⟨E, hA'.trans hE, hEc⟩

end Images

/-- If `f` is a closed continuous map of a Hausdorff `Σ*`-space onto a Hausdorff space `Y`, then the
closed discrete subsets of the fibres are countable outside a `σ`-closed discrete subset of `Y`
(catalogue problem TBE-OP-4114). -/
public theorem op4114 : LinSigmaStarSpaceClosedImageLasnev := by
  intro X Y _ _ _ ⟨P, hP, 𝒦, h𝒦, hK, hnet⟩ _ f hf hfc hfs
  obtain ⟨D, hD, hDc⟩ := sigma_iUnion fun n ↦
    sigma_bad h𝒦 hK hnet hP hf hfc hfs n _ _ Subset.rfl rfl
  refine ⟨D, fun n ↦ ⟨hDc n _ Subset.rfl, ⟨discreteTopology_iff_forall_isClosed.mpr fun E ↦ ?_⟩⟩,
    fun y hy E hE hEd ↦ ?_⟩
  · have h1 := (hDc n (Subtype.val '' E) (Subtype.coe_image_subset _ _)).preimage
      (continuous_subtypeVal (p := (· ∈ D n)))
    rwa [preimage_image_eq _ Subtype.val_injective] at h1
  · -- all subsets of the closed discrete set are closed in `X`
    have hEc : AllClosed (Subtype.val '' E : Set X) := by
      intro B hB
      have hd := hEd.to_subtype
      have h2 : IsClosed (Subtype.val '' (Subtype.val ⁻¹' (Subtype.val ⁻¹' B) : Set E)) :=
        hE.isClosedEmbedding_subtypeVal.isClosedMap _ (isClosed_discrete _)
      have h3 := (isClosed_singleton.preimage hf).isClosedEmbedding_subtypeVal.isClosedMap _ h2
      convert h3 using 1
      ext x
      constructor
      · intro hx
        obtain ⟨e, he, rfl⟩ := hB hx
        exact ⟨e, ⟨⟨e, he⟩, hx, rfl⟩, rfl⟩
      · rintro ⟨_, ⟨e, he, rfl⟩, rfl⟩
        exact he
    have h1 (e : E) : ∃ n, ∃ A ∈ P n, e.val.val ∈ A ∧ (A ∩ Subtype.val '' E).Finite := by
      obtain ⟨K, hKmem, heK⟩ : ∃ K ∈ 𝒦, e.val.val ∈ K := by
        have : e.val.val ∈ ⋃₀ 𝒦 := h𝒦 ▸ mem_univ _
        exact this
      have hfin : (K ∩ Subtype.val '' E).Finite := finite_of_isCountablyCompact
        (isCountablyCompact_iff_countablyCompactSpace.mpr (hK K hKmem).2) inter_subset_left
        fun B hB ↦ hEc B (hB.trans inter_subset_right)
      obtain ⟨A, hA, hKA, hAU⟩ := hnet K hKmem (Subtype.val '' E \ K)ᶜ
        (hEc _ sdiff_subset).isOpen_compl fun x hx h ↦ h.2 hx
      obtain ⟨n, hn⟩ := mem_iUnion.mp hA
      exact ⟨n, A, hn, hKA heK, hfin.subset fun x hx ↦
        ⟨by_contra fun h ↦ hAU hx.1 ⟨hx.2, h⟩, hx.2⟩⟩
    choose n A hA heA hfin using h1
    have hy' (k : ℕ) : {B ∈ P k | y ∈ f '' B}.Finite :=
      not_infinite.mp fun h ↦ hy (hD (mem_iUnion.mpr ⟨k, h⟩))
    have h2 : Subtype.val '' E ⊆ ⋃ k, ⋃ B ∈ {B ∈ P k | y ∈ f '' B ∧
        (B ∩ Subtype.val '' E).Finite}, B ∩ Subtype.val '' E := by
      rintro _ ⟨e, he, rfl⟩
      refine mem_iUnion.mpr ⟨n ⟨e, he⟩, mem_iUnion₂.mpr ⟨A ⟨e, he⟩, ⟨hA _, ⟨e, heA _, ?_⟩,
        hfin _⟩, heA ⟨e, he⟩, e, he, rfl⟩⟩
      exact e.property
    have h3 (k : ℕ) : {B ∈ P k | y ∈ f '' B ∧ (B ∩ Subtype.val '' E).Finite}.Countable := by
      refine ((hy' k).subset ?_).countable
      rintro B ⟨h, h', -⟩
      exact ⟨h, h'⟩
    have h4 : (Subtype.val '' E).Countable :=
      (countable_iUnion fun k ↦ (h3 k).biUnion fun B
        (hB : B ∈ P k ∧ y ∈ f '' B ∧ (B ∩ Subtype.val '' E).Finite) ↦ hB.2.2.countable).mono h2
    exact Set.countable_of_injective_of_countable_image Subtype.val_injective.injOn h4

end TopologyByExample.OpenProblems.Resolved.StarImages
