/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ThomasPlank
public import TopologyByExample.Spaces.FiniteSupportOrdinalPower
public import TopologyByExample.Spaces.DieudonnePlankCardinality
public import TopologyByExample.Spaces.ModifiedFort
public import TopologyByExample.Spaces.RealsCocountablePoint
public import TopologyByExample.Theorems.FortSpaces
public import TopologyByExample.Spaces.BoxRealPower
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Spaces.OpcArensFort
public import TopologyByExample.Spaces.RadialInterval
public import TopologyByExample.Spaces.CountableBouquetOfCircles
public import TopologyByExample.Theorems.CompleteBiconnectedPart02
public import TopologyByExample.Spaces.OpcRationals
public import TopologyByExample.Spaces.WeakHilbert
public import TopologyByExample.Spaces.SequentialFan
public import TopologyByExample.Spaces.ContinuumCube
public import TopologyByExample.Spaces.NaturalsContinuumPower
public import TopologyByExample.Spaces.NaturalsSupercontinuumPower

/-!
# The α-properties of converging sets

Each property asks for a single converging set capturing parts of countably
many given converging sets. Only the intermediate property α₁.₅ requires
pairwise disjoint input sets.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Topology Set Filter TopologicalSpace Function

namespace TopologyByExample.Alpha

/-- The five requirements on the amalgamation. -/
inductive Kind
  /-- Almost all of every set. -/
  | one
  /-- Almost all of infinitely many disjoint sets. -/
  | half
  /-- Infinitely many points of every set. -/
  | two
  /-- Infinitely many points of infinitely many sets. -/
  | three
  /-- At least one point of infinitely many sets. -/
  | four

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] {k : Kind}

/-- The cofinite filter on a set converges to a point. -/
def Converges (x : X) (A : Set X) : Prop :=
  ∀ U ∈ 𝓝 x, (A \ U).Finite

/-- How the amalgamation is required to meet the individual sets. -/
def Captures (s : ℕ → Set X) (A : Set X) : Kind → Prop
  | .one => ∀ n, (s n \ A).Finite
  | .half => {n | (s n \ A).Finite}.Infinite
  | .two => ∀ n, (s n ∩ A).Infinite
  | .three => {n | (s n ∩ A).Infinite}.Infinite
  | .four => {n | (s n ∩ A).Nonempty}.Infinite

/-- The α-property for the indicated parameter. -/
class Space (k : Kind) (X : Type*) [TopologicalSpace X] : Prop where
  /-- Amalgamate the given family of converging sets. -/
  out : ∀ x : X, ∀ s : ℕ → Set X,
    (∀ n, (s n).Countable ∧ (s n).Infinite ∧ Converges x (s n)) →
    (k = .half → Pairwise (Disjoint on s)) →
    ∃ A ⊆ ⋃ n, s n, A.Countable ∧ A.Infinite ∧ Converges x A ∧ Captures s A k

omit [TopologicalSpace X] [TopologicalSpace Y] in
private theorem captures_image {f : X → Y} (hi : Injective f) {s : ℕ → Set X} {A : Set X}
    (h : Captures (fun n ↦ f '' s n) (f '' A) k) : Captures s A k := by
  cases k <;> simp only [Captures, ← image_sdiff hi, ← image_inter hi] at h ⊢
  · exact fun n ↦ (h n).of_finite_image hi.injOn
  · exact h.mono fun n hn ↦ Set.Finite.of_finite_image hn hi.injOn
  · exact fun n ↦ Set.Infinite.of_image f (h n)
  · exact h.mono fun n hn ↦ Set.Infinite.of_image f hn
  · exact h.mono fun n hn ↦ image_nonempty.mp hn

/-- Each of the five properties is hereditary. -/
theorem of_embedding [h : Space k Y] {f : X → Y} (hf : IsEmbedding f) : Space k X := by
  constructor
  intro x s hs hd
  have hi := hf.injective
  obtain ⟨A, ha, hc, hinf, ht, hk⟩ := h.out (f x) (fun n ↦ f '' s n)
    (fun n ↦ ⟨(hs n).1.image f, (hs n).2.1.image hi.injOn, fun U hu ↦
      (((hs n).2.2 _ (hf.continuous.continuousAt.preimage_mem_nhds hu)).image f).subset
        (by rintro _ ⟨⟨y, hy, rfl⟩, hy'⟩; exact ⟨y, ⟨hy, hy'⟩, rfl⟩)⟩)
    (fun he i j hij ↦ disjoint_image_of_injective hi (hd he hij))
  rw [← image_iUnion] at ha
  have he := image_preimage_eq_of_subset (ha.trans (image_subset_range _ _))
  refine ⟨f ⁻¹' A, (image_subset_image_iff hi).mp (by rwa [he]),
    hc.preimage hi, .of_image f (by rwa [he]), ?_, captures_image hi (by rwa [he])⟩
  intro U hu
  rw [hf.isInducing.nhds_eq_comap] at hu
  obtain ⟨V, hv, hvu⟩ := mem_comap.mp hu
  exact ((ht V hv).preimage hi.injOn).subset fun _ hy ↦ ⟨hy.1, fun h ↦ hy.2 (hvu h)⟩

/-- Homeomorphisms preserve every α-property. -/
theorem space_iff (e : X ≃ₜ Y) : Space k X ↔ Space k Y :=
  ⟨fun _ ↦ of_embedding e.symm.isEmbedding, fun _ ↦ of_embedding e.isEmbedding⟩

/-- Both factors are subspaces of a nonempty product. -/
theorem factors [Nonempty X] [Nonempty Y] [Space .four (X × Y)] :
    Space .four X ∧ Space .four Y :=
  ⟨of_embedding (isEmbedding_prodMkLeft (Classical.arbitrary Y)),
    of_embedding (isEmbedding_prodMkRight (Classical.arbitrary X))⟩

/-- The original space embeds in its one-point compactification. -/
theorem onePoint [Space .four (OnePoint X)] : Space .four X :=
  of_embedding OnePoint.isOpenEmbedding_coe.isEmbedding

private theorem all_infinite {p : ℕ → Prop} (h : ∀ n, p n) : {n | p n}.Infinite :=
  Set.infinite_univ.mono fun n _ ↦ h n

/-- Almost all of every set gives almost all of infinitely many. -/
theorem one_half (h : Space .one X) : Space .half X := by
  constructor
  intro x s hs _
  obtain ⟨A, ha, hc, hi, ht, hk⟩ := h.out x s hs (by simp)
  exact ⟨A, ha, hc, hi, ht, all_infinite (fun n ↦ hk n)⟩

/-- Almost all of an infinite set is infinite. -/
theorem one_two (h : Space .one X) : Space .two X := by
  constructor
  intro x s hs _
  obtain ⟨A, ha, hc, hi, ht, hk⟩ := h.out x s hs (by simp)
  refine ⟨A, ha, hc, hi, ht, fun n ↦ ?_⟩
  simpa using (hs n).2.1.sdiff (hk n)

/-- An infinite intersection with every set suffices for infinitely many. -/
theorem two_three (h : Space .two X) : Space .three X := by
  constructor
  intro x s hs _
  obtain ⟨A, ha, hc, hi, ht, hk⟩ := h.out x s hs (by simp)
  exact ⟨A, ha, hc, hi, ht, all_infinite (fun n ↦ hk n)⟩

/-- An infinite intersection is nonempty. -/
theorem three_four (h : Space .three X) : Space .four X := by
  constructor
  intro x s hs _
  obtain ⟨A, ha, hc, hi, ht, hk⟩ := h.out x s hs (by simp)
  change {n | (s n ∩ A).Infinite}.Infinite at hk
  exact ⟨A, ha, hc, hi, ht, hk.mono fun _ hn ↦ Set.Infinite.nonempty hn⟩

private theorem diagonal (x : X) (s : ℕ → Set X)
    (hs : ∀ n, (s n).Countable ∧ (s n).Infinite ∧ Converges x (s n))
    (h : ∀ s : Set X, s.Countable → (𝓝[s] x).IsCountablyGenerated) :
    ∃ A ⊆ ⋃ n, s n, A.Countable ∧ A.Infinite ∧ Converges x A ∧ Captures s A .one := by
  let B := ⋃ n, s n
  have hc : B.Countable := countable_iUnion fun n ↦ (hs n).1
  have := h B hc
  obtain ⟨U, hu⟩ := (𝓝[B] x).exists_antitone_basis
  let A := ⋃ n, s n ∩ U n
  have ha : A ⊆ B := iUnion_mono fun _ ↦ inter_subset_left
  have hfin (n : ℕ) : (s n \ A).Finite := by
    obtain ⟨V, hv, hsub⟩ := mem_nhdsWithin_iff_exists_mem_nhds_inter.mp (hu.mem n)
    refine ((hs n).2.2 V hv).subset fun z hz ↦ ⟨hz.1, fun hzv ↦ hz.2 ?_⟩
    exact mem_iUnion.mpr ⟨n, hz.1, hsub ⟨hzv, mem_iUnion.mpr ⟨n, hz.1⟩⟩⟩
  refine ⟨A, ha, hc.mono ha, ((hs 0).2.1.sdiff (hfin 0)).mono
    (fun _ hz ↦ by by_contra k; exact hz.2 ⟨hz.1, k⟩), ?_, hfin⟩
  intro V hv
  obtain ⟨N, hn⟩ := hu.mem_iff.mp (mem_nhdsWithin_of_mem_nhds hv)
  refine ((finite_Iio N).biUnion (t := fun n ↦ s n \ V) fun n _ ↦
    (hs n).2.2 V hv).subset ?_
  rintro z ⟨hz, hzv⟩
  obtain ⟨n, hzn, hzu⟩ := mem_iUnion.mp hz
  exact mem_iUnion₂.mpr ⟨n, lt_of_not_ge (fun h ↦ hzv (hn (hu.antitone h hzu))), hzn, hzv⟩

private theorem of_countably_generated
    (h : ∀ x : X, ∀ s : Set X, s.Countable → (𝓝[s] x).IsCountablyGenerated) : Space .one X := by
  constructor
  intro x s hs _
  exact diagonal x s hs (h x)

/-- A decreasing countable neighbourhood base gives a simultaneous diagonal cut. -/
theorem firstCountable [FirstCountableTopology X] : Space .one X :=
  of_countably_generated fun _ _ _ ↦ inferInstance


/-- A fan of injective convergent sequences whose diagonals miss neighbourhoods. -/
theorem not_four_of_fan (x : X) (p : ℕ → ℕ → X)
    (hi : ∀ i j m n, p i m = p j n → i = j ∧ m = n)
    (ht : ∀ n, Tendsto (p n) atTop (𝓝 x))
    (hd : ∀ d : ℕ → ℕ, ∃ U ∈ 𝓝 x, ∀ n, p n (d n) ∉ U) : ¬Space .four X := by
  intro h
  have hs (n : ℕ) : Converges x (range (p n)) := by
    intro U hu
    have hfin : (p n ⁻¹' U)ᶜ.Finite := mem_cofinite.mp (by
      rw [Nat.cofinite_eq_atTop]
      exact ht n hu)
    exact (hfin.image (p n)).subset (by rintro _ ⟨⟨k, rfl⟩, hk⟩; exact ⟨k, hk, rfl⟩)
  obtain ⟨A, -, -, -, ha, hk⟩ := h.out x (fun n ↦ range (p n))
    (fun n ↦ ⟨countable_range _, infinite_range_of_injective
      (fun a b e ↦ (hi n n a b e).2), hs n⟩) (by simp)
  choose d hd' using fun n ↦ Classical.skolem.mp
    (show ∀ _ : Unit, ∃ k, (range (p n) ∩ A).Nonempty → p n k ∈ A from by
      intro _
      by_cases he : (range (p n) ∩ A).Nonempty
      · obtain ⟨_, ⟨k, rfl⟩, hk⟩ := he
        exact ⟨k, fun _ ↦ hk⟩
      · exact ⟨0, fun h ↦ (he h).elim⟩)
  obtain ⟨U, hu, hdU⟩ := hd fun n ↦ d n ()
  exact hk (Set.Finite.of_injOn (t := A \ U) (f := fun n ↦ p n (d n ()))
    (fun n hn ↦ ⟨hd' n () hn, hdU n⟩) (fun i _ j _ h ↦ (hi i j _ _ h).1) (ha U hu))

open SequentialFan in
/-- Every diagonal in the sequential fan misses a neighbourhood of the vertex. -/
theorem sequentialFan : ¬Space .four SequentialFan := by
  apply not_four_of_fan vertex pt (fun _ _ _ _ ↦ pt_inj.mp)
    (fun n ↦ tendsto_pt_vertex n injective_id)
  intro d
  refine ⟨(range fun n ↦ pt n (d n))ᶜ, ?_, fun n h ↦ h ⟨n, rfl⟩⟩
  refine (isOpen_of_vertex_mem (fun m ↦ (finite_singleton (d m)).subset ?_)).mem_nhds ?_
  · intro k hk
    obtain ⟨n, hn⟩ := not_not.mp hk
    obtain ⟨rfl, rfl⟩ := pt_inj.mp hn
    rfl
  · rintro ⟨n, hn⟩
    exact pt_ne_vertex n _ hn

/-- The iterated compactification contains the original fan in one summand. -/
theorem convergingSequence : ¬Space .four (OnePoint (OnePoint SequentialFan × ℕ)) := by
  intro h
  have h' := onePoint (X := OnePoint SequentialFan × ℕ)
  have := factors (X := OnePoint SequentialFan) (Y := ℕ) |>.1
  exact sequentialFan onePoint

private theorem power {I : Type*} [T1Space X] [Nontrivial X] (c : I → ℕ → ℕ)
    (hc : Surjective c) : ¬Space .four (I → X) := by
  obtain ⟨a, b, hab⟩ := exists_pair_ne X
  let p : ℕ → ℕ → I → X := fun n k i ↦ if c i n = k then a else b
  have test (n k : ℕ) (i : I) : p n k i = a ↔ c i n = k := by simp [p, hab.symm]
  apply not_four_of_fan (fun _ ↦ b) p
  · intro n m j k he
    obtain ⟨i, hi⟩ := hc (fun _ ↦ j)
    have hjk : j = k := by
      have h := (test m k i).mp (he ▸ (test n j i).mpr (by rw [hi]))
      simpa [hi] using h
    refine ⟨?_, hjk⟩
    by_contra hn
    obtain ⟨l, hl⟩ := hc (fun r ↦ if r = n then j else k + 1)
    have h := (test m k l).mp (he ▸ (test n j l).mpr (by simp [hl]))
    simp [hl, Ne.symm hn] at h
  · intro n
    apply tendsto_pi_nhds.mpr
    intro i
    exact tendsto_const_nhds.congr' ((eventually_gt_atTop (c i n)).mono fun k hk ↦ by
      simp [p, hk.ne])
  · intro d
    obtain ⟨i, hi⟩ := hc d
    exact ⟨_, (continuous_apply i).continuousAt.preimage_mem_nhds
      (isOpen_compl_singleton.mem_nhds hab.symm), fun n hn ↦ hn ((test n _ i).mpr (by rw [hi]))⟩

open Cardinal in
private theorem codes : Nonempty (unitInterval ≃ (ℕ → ℕ)) := by
  apply Cardinal.eq.mp
  simp [mk_unitInterval, aleph0_power_aleph0]

/-- A coordinate for every diagonal gives a copy of the fan obstruction. -/
theorem continuumCube : ¬Space .four ContinuumCube := by
  obtain ⟨e⟩ := codes
  exact power e e.surjective

/-- The naturals to the continuum power fail α₄. -/
theorem naturals : ¬Space .four NaturalsContinuumPower := by
  obtain ⟨e⟩ := codes
  exact power e e.surjective

/-- The naturals to the power of the power set of the continuum fail α₄. -/
theorem supercontinuum : ¬Space .four NaturalsSupercontinuumPower := by
  obtain ⟨e⟩ := codes
  exact power (e ∘ invFun (singleton : unitInterval → Set unitInterval))
    (e.surjective.comp (invFun_surjective singleton_injective))


omit [TopologicalSpace X] in
private theorem choose_distinct (s : ℕ → Set X) (hs : ∀ n, (s n).Infinite) :
    ∃ f : ℕ → X, Injective f ∧ ∀ n, f n ∈ s n := by
  classical
  have ex (n : ℕ) (g : ∀ i, i < n → X) := (hs n).exists_notMem_finite
    (finite_range (fun i : Fin n ↦ g i i.isLt))
  let F (n : ℕ) (g : ∀ i, i < n → X) := (ex n g).choose
  let f := Nat.lt_wfRel.wf.fix (C := fun _ ↦ X) F
  have hf (n : ℕ) : f n ∈ s n ∧ f n ∉ range (fun i : Fin n ↦ f i) := by
    have hh := (ex n (fun i _ ↦ f i)).choose_spec
    have he : f n = F n (fun i _ ↦ f i) := WellFounded.fix_eq _ _ _
    rw [he]
    exact hh
  refine ⟨f, ?_, fun n ↦ (hf n).1⟩
  intro a b he
  rcases lt_trichotomy a b with h | h | h
  · exact ((hf b).2 ⟨⟨a, h⟩, he⟩).elim
  · exact h
  · exact ((hf a).2 ⟨⟨b, h⟩, he.symm⟩).elim

/-- Split the input sets into disjoint infinite blocks indexed by pairs.
The nth new set contains one block from each of the first n + 1 old sets. -/
theorem half_two (h : Space .half X) : Space .two X := by
  constructor
  intro x s hs _
  let e : ℕ × (ℕ × ℕ) ≃ ℕ := (Equiv.prodCongr (Equiv.refl ℕ) Nat.pairEquiv).trans Nat.pairEquiv
  obtain ⟨f, hf, hfs⟩ := choose_distinct (fun n ↦ s (e.symm n).1) (fun n ↦ (hs _).2.1)
  let b (i n : ℕ) := range fun k ↦ f (e (i, n, k))
  have hb (i n : ℕ) : b i n ⊆ s i := by
    rintro _ ⟨k, rfl⟩
    simpa using hfs (e (i, n, k))
  have hi (i n : ℕ) : (b i n).Infinite :=
    infinite_range_of_injective (fun _ _ he ↦ (Prod.mk.inj (Prod.mk.inj
      (e.injective (hf he))).2).2)
  let t (n : ℕ) := ⋃ i ∈ Iic n, b i n
  have ht (n : ℕ) : t n ⊆ ⋃ j, s j := iUnion₂_subset fun i _ ↦
    (hb i n).trans (subset_iUnion s i)
  have htc := countable_iUnion (fun i ↦ (hs i).1)
  have ht' (n : ℕ) : Converges x (t n) := by
    intro U hu
    refine ((finite_Iic n).biUnion (t := fun i ↦ s i \ U)
      (fun i _ ↦ (hs i).2.2 U hu)).subset ?_
    rintro z ⟨hz, hz'⟩
    obtain ⟨i, hin, hzi⟩ := mem_iUnion₂.mp hz
    exact mem_iUnion₂.mpr ⟨i, hin, hb i n hzi, hz'⟩
  have hd : Pairwise (Disjoint on t) := by
    intro n m hnm
    apply disjoint_left.mpr
    intro z hzn hzm
    obtain ⟨i, _, k, rfl⟩ := mem_iUnion₂.mp hzn
    obtain ⟨j, _, l, he⟩ := mem_iUnion₂.mp hzm
    exact hnm ((Prod.mk.inj (Prod.mk.inj (e.injective (hf he))).2).1.symm)
  obtain ⟨A, ha, hc, ha', hk, hA⟩ := h.out x t
    (fun n ↦ ⟨htc.mono (ht n), (hi n n).mono (subset_iUnion₂ n (mem_Iic.mpr le_rfl)),
      ht' n⟩) (fun _ ↦ hd)
  refine ⟨A, ha.trans (iUnion_subset ht), hc, ha', hk, fun i ↦ ?_⟩
  change {n | (t n \ A).Finite}.Infinite at hA
  obtain ⟨n, hn, hin⟩ := hA.exists_notMem_finite (finite_Iio i)
  change (t n \ A).Finite at hn
  refine ((hi i n).sdiff hn).mono fun z (hz : z ∈ b i n \ (t n \ A)) ↦ ⟨hb i n hz.1, ?_⟩
  by_contra hza
  exact hz.2 ⟨mem_iUnion₂.mpr ⟨i, mem_Iic.mpr (not_lt.mp hin), hz.1⟩, hza⟩


private def Small (X : Type*) [TopologicalSpace X] :=
  ∀ x : X, ∀ s : Set X, s.Countable → (𝓝[s] x).IsCountablyGenerated

private theorem small_prod (hx : Small X) (hy : Small Y) : Small (X × Y) := by
  rintro ⟨x,y⟩ s hs
  have := hx x _ (hs.image Prod.fst)
  have := hy y _ (hs.image Prod.snd)
  have he : 𝓝[s] (x,y) = comap Prod.fst (𝓝[Prod.fst '' s] x) ⊓
      comap Prod.snd (𝓝[Prod.snd '' s] y) ⊓ 𝓟 s := by
    rw [nhdsWithin, nhds_prod_eq, prod_eq_inf, nhdsWithin, nhdsWithin, comap_inf, comap_inf,
      comap_principal, comap_principal]
    have h₁ := principal_mono.mpr (subset_preimage_image Prod.fst s)
    have h₂ := principal_mono.mpr (subset_preimage_image Prod.snd s)
    exact le_antisymm
      (le_inf (le_inf (le_inf (inf_le_left.trans inf_le_left) (inf_le_right.trans h₁))
        (le_inf (inf_le_left.trans inf_le_right) (inf_le_right.trans h₂))) inf_le_right)
      (le_inf (le_inf (inf_le_left.trans (inf_le_left.trans inf_le_left))
        (inf_le_left.trans (inf_le_right.trans inf_le_left))) inf_le_right)
  rw [he]
  infer_instance

private theorem small_pi (hx : Small X) : Small (ℕ → X) := by
  intro x s hs
  have : ∀ n : ℕ, (𝓝[eval n '' s] (x n)).IsCountablyGenerated :=
    fun n ↦ hx _ _ (hs.image _)
  have he : 𝓝[s] x = (⨅ n, comap (eval n) (𝓝[eval n '' s] (x n))) ⊓ 𝓟 s := by
    rw [nhdsWithin, nhds_pi]
    change (⨅ n, comap (eval n) (𝓝 (x n))) ⊓ 𝓟 s = _
    simp only [nhdsWithin, comap_inf, comap_principal]
    refine le_antisymm (le_inf (le_iInf fun n ↦ le_inf (inf_le_left.trans (iInf_le _ n))
      (inf_le_right.trans (principal_mono.mpr (subset_preimage_image _ _)))) inf_le_right) ?_
    exact inf_le_inf_right _ (iInf_mono fun _ ↦ inf_le_left)
  rw [he]
  infer_instance

private theorem small_of_singleton {x : X} {s : Set X} (h : {x} ∈ 𝓝[s] x) :
    (𝓝[s] x).IsCountablyGenerated := by
  by_cases hx : x ∈ s
  · have he : 𝓝[s] x = pure x :=
      le_antisymm (by rw [← principal_singleton]; exact le_principal_iff.mpr h)
        (pure_le_nhdsWithin hx)
    rw [he]
    infer_instance
  · have he : 𝓝[s] x = ⊥ := empty_mem_iff_bot.mp <| mem_of_superset
      (inter_mem self_mem_nhdsWithin h) fun z hz ↦ (hx (hz.2 ▸ hz.1)).elim
    rw [he]
    infer_instance

private theorem small_cofinite [T1Space X] {x : X} (h : cofinite ≤ 𝓝 x)
    {s : Set X} (hs : s.Countable) : (𝓝[s] x).IsCountablyGenerated := by
  have : (cofinite ⊓ 𝓟 s).IsCountablyGenerated := by
    have : Countable s := hs.to_subtype
    have he := map_comap (cofinite : Filter X) (Subtype.val : s → X)
    rw [Subtype.val_injective.comap_cofinite_eq, Subtype.range_val] at he
    rw [← he]
    infer_instance
  have he : 𝓝 x = cofinite ⊔ pure x := by
    refine le_antisymm ?_ (sup_le h (pure_le_nhds x))
    intro U hu
    obtain ⟨hc, hp⟩ := mem_sup.mp hu
    have hU : IsOpen U := by simpa using (mem_cofinite.mp hc).isClosed.isOpen_compl
    exact hU.mem_nhds hp
  rw [nhdsWithin, he, inf_sup_right]
  infer_instance

open scoped _root_.OnePoint

private theorem small_fort [DiscreteTopology X] : Small (OnePoint X) := by
  intro x s hs
  cases x using OnePoint.rec with
  | infty => exact small_cofinite FortSpaces.nhds_infty_le_cofinite hs
  | coe x =>
    apply small_of_singleton
    apply mem_nhdsWithin_of_mem_nhds
    rw [OnePoint.nhds_coe_eq, nhds_discrete]
    simp

private theorem small_ordinal : Small (OnePoint OmegaOne) := by
  intro x s hs
  cases x using OnePoint.rec with
  | infty =>
    obtain ⟨b,hb⟩ := OmegaOne.bddAbove_of_countable (hs.preimage OnePoint.coe_injective)
    have hk : IsClosed (((↑) : OmegaOne → OnePoint OmegaOne) '' Iic b) :=
      ((OmegaOne.isCompact_Iic b).image OnePoint.continuous_coe).isClosed
    apply small_of_singleton
    refine mem_nhdsWithin_iff_exists_mem_nhds_inter.mpr ⟨_, hk.isOpen_compl.mem_nhds
      (by simp), ?_⟩
    rintro z ⟨hz, hzs⟩
    cases z using OnePoint.rec with
    | infty => rfl
    | coe z => exact (hz ⟨z, hb hzs, rfl⟩).elim
  | coe x =>
    rw [nhdsWithin, OnePoint.nhds_coe_eq]
    infer_instance

private theorem small_fortissimo {A : Type*} : Small (Fortissimo A) := by
  intro x s hs
  have hc := Fortissimo.isClosed_of_countable
    ((hs.mono (sdiff_subset (t := {x}))).preimage Fortissimo.some_injective)
  apply small_of_singleton
  exact mem_nhdsWithin_iff_exists_mem_nhds_inter.mpr
    ⟨_, hc.isOpen_compl.mem_nhds (by simp), fun _ hz ↦ by
      by_contra hn
      exact hz.1 ⟨hz.2, hn⟩⟩

/-- Countable subsets of a Fort space inherit countable local bases. -/
theorem fort [DiscreteTopology X] : Space .one (OnePoint X) :=
  of_countably_generated small_fort

/-- Both added points have cofinite neighbourhoods. -/
theorem modified : Space .one (ModifiedFort ℝ) := by
  apply of_countably_generated
  intro x s hs
  cases x with
  | infty b => exact small_cofinite (ModifiedFort.cofinite_le_nhds_infty b) hs
  | coe x => exact small_of_singleton (mem_nhdsWithin_of_mem_nhds
      ((ModifiedFort.isOpen_singleton_some x).mem_nhds (mem_singleton _)))

/-- Removing the corner preserves the property of the product. -/
theorem thomas : Space .one ThomasPlank := by
  have : Space .one (OnePoint (WithDiscreteTopology ℝ) × OnePoint ℕ) :=
    of_countably_generated (small_prod small_fort small_fort)
  exact of_embedding IsEmbedding.subtypeVal

/-- Countable ordinals are bounded below the last point. -/
theorem ordinal : Space .one (OnePoint OmegaOne) := of_countably_generated small_ordinal

private theorem small_successor : Small (Iio (Ordinal.omega0 + 1 : Ordinal.{0})) := by
  obtain ⟨e, _⟩ := FortSpaces.exists_homeomorph_Iio_omega0_add_one (X := ℕ)
  have := FortSpaces.firstCountableTopology (X := ℕ)
  have := e.symm.isEmbedding.isInducing.firstCountableTopology
  exact fun _ _ _ ↦ inferInstance

/-- Countable subsets have countable local bases in the closed Tychonoff plank. -/
theorem tychonoff : Space .one (OnePoint OmegaOne × Iio (Ordinal.omega0 + 1 : Ordinal.{0})) :=
  of_countably_generated (small_prod small_ordinal small_successor)

/-- Countable subsets have countable local bases in the Dieudonné plank. -/
theorem dieudonne : Space .one DieudonnePlankCardinality.AlephOnePlank :=
  of_countably_generated (small_prod small_fortissimo small_successor)

/-- The product of the ordinal spaces ω₁ and ω₁ + 1. -/
theorem ordinalProd : Space .one (OmegaOne × OnePoint OmegaOne) :=
  of_countably_generated (small_prod (fun _ _ _ ↦ inferInstance) small_ordinal)

/-- Restrict the countable power of the closed ordinal interval to finite supports. -/
theorem finiteSupport : Space .one FiniteSupportOrdinalPower.Space := by
  have : Space .one (ℕ → OnePoint OmegaOne) := of_countably_generated (small_pi small_ordinal)
  exact of_embedding IsEmbedding.subtypeVal


private theorem tendsto_of_infinite {x : X} {A : Set X} (h : Converges x A)
    (hi : A.Infinite) : ∃ f : ℕ → X, Injective f ∧ (∀ n, f n ∈ A) ∧ Tendsto f atTop (𝓝 x) := by
  obtain ⟨f, hf, hfa⟩ := choose_distinct (fun _ ↦ A) (fun _ ↦ hi)
  refine ⟨f, hf, hfa, ?_⟩
  rw [← Nat.cofinite_eq_atTop]
  intro U hu
  exact mem_cofinite.mpr (((h U hu).preimage hf.injOn).subset fun n hn ↦ ⟨hfa n, hn⟩)

/-- Without an injective convergent sequence there are no families to amalgamate. -/
theorem of_no_sequence (h : ¬HasNontrivialConvergentSequence X) : Space .one X := by
  constructor
  intro x s hs _
  obtain ⟨f,hf,_,ht⟩ := tendsto_of_infinite (hs 0).2.2 (hs 0).2.1
  exact (h ⟨f,x,hf,ht⟩).elim

open RealsCocountablePoint in
/-- No infinite set converges to infinity, and the real points have countable bases. -/
theorem reals : Space .one RealsCocountablePoint := by
  constructor
  intro x s hs hd
  rcases eq_infty_or_exists x with rfl | ⟨t, rfl⟩
  · have hi := (hs 0).2.1.sdiff (finite_singleton infty)
    obtain ⟨f, _, hf, ht⟩ := tendsto_of_infinite (x := infty) (A := s 0 \ {infty})
      (fun U hu ↦ ((hs 0).2.2 U hu).subset (fun _ hz ↦ ⟨hz.1.1, hz.2⟩)) hi
    apply False.elim
    refine infty_notMem_range (isSeqClosed_range_ofReal (x := f) ?_ ht)
    intro n
    rcases eq_infty_or_exists (f n) with he | ⟨y, hy⟩
    · exact ((hf n).2 he).elim
    · exact ⟨y, hy.symm⟩
  · have := isOpenEmbedding_ofReal.map_nhds_eq t
    have : IsCountablyGenerated (𝓝 (ofReal t)) := by rw [← this]; infer_instance
    exact diagonal _ s hs (fun _ _ ↦ inferInstance)

open BoxRealPower in
/-- Each coordinate axis gives a spine, and an open box misses any diagonal. -/
theorem box : ¬Space .four BoxRealPower.Space := by
  let z : BoxRealPower.Space := ⟨fun _ ↦ 0⟩
  let t (k : ℕ) : ℝ := ((k : ℝ) + 1)⁻¹
  have ht : Injective t := by
    intro m n he
    simpa [t] using he
  have hn (k : ℕ) : t k ≠ 0 := by unfold t; positivity
  apply not_four_of_fan z (fun n k ↦ coordinateLine z n (t k))
  · intro i j m n he
    have h := congrArg (fun y ↦ y.coord i) he
    by_cases hij : i = j
    · subst j
      exact ⟨rfl, ht (by simpa [coordinateLine] using h)⟩
    · exact (hn m (by simpa [coordinateLine, z, hij] using h)).elim
  · intro n
    have h : Tendsto t atTop (𝓝 0) := tendsto_one_div_add_atTop_nhds_zero_nat
      |>.congr' (Eventually.of_forall fun _ ↦ one_div _)
    have he : coordinateLine z n 0 = z := by simp [coordinateLine,z]
    have hlim := ((continuous_coordinateLine z n).tendsto _).comp h
    rwa [he] at hlim
  · intro d
    exact ⟨BoxRealPower.box (fun i ↦ {t (d i)}ᶜ),
      (isOpen_box (fun _ ↦ isOpen_compl_singleton)).mem_nhds
        (fun i ↦ (hn _).symm), fun i h ↦ h i (by simp [coordinateLine])⟩


/-- The old points cannot be limits of injective sequences. Every neighbourhood of the new
point is cofinite. -/
theorem opcArensFort : Space .one (OnePoint ArensFort) := by
  constructor
  intro x s hs hd
  cases x using OnePoint.rec with
  | infty =>
    have h : cofinite ≤ 𝓝 (∞ : OnePoint ArensFort) := by
      intro U hu
      obtain ⟨V, hvu, hv, hx⟩ := mem_nhds_iff.mp hu
      have hk := ArensFort.finite_of_isCompact ((OnePoint.isOpen_def.mp hv).1 hx)
      apply mem_cofinite.mpr
      refine (hk.image ((↑) : ArensFort → OnePoint ArensFort)).subset ?_
      intro z hz
      cases z using OnePoint.rec with
      | infty => exact (hz (hvu hx)).elim
      | coe z => exact ⟨z, fun he ↦ hz (hvu he), rfl⟩
    refine ⟨_, Subset.rfl, countable_iUnion (fun i ↦ (hs i).1),
      (hs 0).2.1.mono (subset_iUnion s 0), fun U hu ↦
        (mem_cofinite.mp (h hu)).subset (fun _ hz ↦ hz.2), fun n ↦ ?_⟩
    exact finite_empty.subset fun _ hz ↦ (hz.2 (subset_iUnion s n hz.1)).elim
  | coe x =>
    let f := ((↑) : ArensFort → OnePoint ArensFort)
    have hi : (f ⁻¹' s 0).Infinite := by
      intro hf
      apply (hs 0).2.1
      refine ((hf.image f).insert ∞).subset ?_
      intro z hz
      cases z using OnePoint.rec with
      | infty => exact .inl rfl
      | coe z => exact .inr ⟨z, hz, rfl⟩
    have ht : Converges x (f ⁻¹' s 0) := by
      intro U hu
      have hk := (hs 0).2.2 _ (OnePoint.isOpenEmbedding_coe.image_mem_nhds.mpr hu)
      exact (hk.preimage OnePoint.coe_injective.injOn).subset fun z hz ↦
        ⟨hz.1, fun he ↦ hz.2 (OnePoint.coe_injective.mem_set_image.mp he)⟩
    obtain ⟨g, hg, _, ht'⟩ := tendsto_of_infinite ht hi
    exact (infinite_range_of_injective hg
      ((ArensFort.finite_of_isCompact ht'.isCompact_insert_range).subset (subset_insert _ _))).elim


open Collapse in
private theorem collapse_fan [MetrizableSpace X] {D : Set X} (hc : IsClosed D)
    (he : interior D = ∅) {f : X → ℝ} (hf : Continuous f)
    (a : ℕ → X) (ha : ∀ n, a n ∈ D) (hfa : ∀ n, f (a n) = n) :
    ¬Space .four (Collapse D) := by
  let _ := TopologicalSpace.metrizableSpaceMetric X
  let B (n : ℕ) := f ⁻¹' Ioo ((n : ℝ) - 1/3) (n + 1/3)
  have hx (n : ℕ) : a n ∈ closure (Dᶜ ∩ B n) := by
    have hd : Dense Dᶜ := interior_eq_empty_iff_dense_compl.mp he
    have hn : B n ∈ 𝓝 (a n) :=
      (isOpen_Ioo.preimage hf).mem_nhds (by simp [hfa])
    apply mem_closure_iff_nhds.mpr
    intro U hu
    obtain ⟨z, ⟨hz, hzb⟩, hzd⟩ := mem_closure_iff_nhds.mp (hd _) _ (inter_mem hu hn)
    exact ⟨z, hz, hzd, hzb⟩
  choose p hp hm ht using fun n ↦ Conj5CantorHomeomorph.exists_injective_sequence_tendsto
    (hx n) (fun h ↦ h.1 (ha n))
  apply not_four_of_fan (mk D (a 0)) (fun n k ↦ mk D (p n k))
  · intro i j m n h
    have h' := eq_of_mk_eq_mk_of_notMem h (hm i m).1
    have he : i = j := by
      have hl : f (p i m) ∈ Ioo ((i : ℝ) - 1/3) (i + 1/3) := (hm i m).2
      have hr : f (p j n) ∈ Ioo ((j : ℝ) - 1/3) (j + 1/3) := (hm j n).2
      rw [h'] at hl
      rcases lt_trichotomy i j with hij | hij | hij
      · have hle : (i : ℝ) + 1 ≤ j := by exact_mod_cast hij
        linarith [hl.2, hr.1]
      · exact hij
      · have hle : (j : ℝ) + 1 ≤ i := by exact_mod_cast hij
        linarith [hr.2, hl.1]
    subst j
    exact ⟨rfl, hp _ h'⟩
  · intro n
    rw [← mk_eq_mk_of_mem (ha n) (ha 0)]
    exact (continuous_mk.tendsto _).comp (ht n)
  · intro d
    have hlf : LocallyFinite fun n ↦ ({p n (d n)} : Set X) := by
      intro y
      obtain ⟨N, hN⟩ := exists_nat_gt (f y + 1)
      refine ⟨_, (isOpen_Iio.preimage hf).mem_nhds
        (show y ∈ f ⁻¹' Iio (f y + 1/3) from by simp), (finite_Iio N).subset ?_⟩
      rintro n ⟨_, rfl, hn⟩
      have h₁ : f (p n (d n)) < f y + 1/3 := hn
      have h₂ : (n : ℝ) - 1/3 < f (p n (d n)) := (hm n (d n)).2.1
      exact mem_Iio.mpr (by exact_mod_cast (show (n : ℝ) < N by linarith))
    have hclosed := isClosedMap_mk hc _ (hlf.isClosed_iUnion fun _ ↦ isClosed_singleton)
    refine ⟨_, hclosed.isOpen_compl.mem_nhds ?_, fun i h ↦ h ⟨_, mem_iUnion.mpr
      ⟨i, mem_singleton _⟩, rfl⟩⟩
    rintro ⟨z, hz, he⟩
    obtain ⟨i, hi⟩ := mem_iUnion.mp hz
    rw [mem_singleton_iff] at hi
    subst z
    exact (hm i _).1 (mem_of_mk_eq_mk_of_mem he (ha 0))

/-- Approach distinct integers in the line before passing to the quotient. -/
theorem bouquet : ¬Space .four CountableBouquet :=
  collapse_fan isClosed_integerPoints interior_integerPoints continuous_id
    (fun n ↦ n) (fun n ↦ ⟨(n : ℤ), by simp⟩) (fun _ ↦ rfl)

open RadialInterval in
/-- Use distinct integral slopes in the wedge of lines. -/
theorem radial : ¬Space .four RadialInterval := by
  let g : Slope → ℝ
    | .vertical => 0
    | .slope s => s
  exact fun h ↦ collapse_fan isClosed_zeroSet interior_zeroSet
    ((continuous_of_discreteTopology (f := g)).comp continuous_snd)
    (fun n ↦ (0, Slope.slope n)) (fun _ ↦ rfl) (fun _ ↦ rfl) ((space_iff homeomorphWedge).mp h)


private theorem rational_rows (a b : ℝ) (hab : a < b) :
    ∃ p : ℕ → ℚ, Injective p ∧ (∀ k, (p k : ℝ) ∈ Ioo a b) ∧
      Tendsto (fun k ↦ (p k : OnePoint ℚ)) atTop (𝓝 ∞) := by
  obtain ⟨x, hx, hxab⟩ := dense_irrational.exists_between hab
  have hx' : Irrational x := hx
  have hxr : x ∈ closure (range ((↑) : ℚ → ℝ) ∩ Ioo a b) := by
    apply mem_closure_iff_nhds.mpr
    intro U hu
    obtain ⟨z, ⟨hz, hzi⟩, hzr⟩ := mem_closure_iff_nhds.mp
      (Rat.denseRange_cast x) _ (inter_mem hu (isOpen_Ioo.mem_nhds hxab))
    exact ⟨z, hz, hzr, hzi⟩
  obtain ⟨f, hf, hm, ht⟩ := Conj5CantorHomeomorph.exists_injective_sequence_tendsto hxr
    (fun h ↦ hx' h.1)
  choose p hp using fun n ↦ (hm n).1
  refine ⟨p, fun i j e ↦ hf (by rw [← hp i, ← hp j, e]), fun n ↦ by
    rw [hp]; exact (hm n).2, ?_⟩
  intro U hu
  obtain ⟨V, hvu, hv, hxv⟩ := mem_nhds_iff.mp hu
  have hk := ((OnePoint.isOpen_def.mp hv).1 hxv).image Rat.isEmbedding_coe_real.continuous
  have hxk : x ∉ ((↑) : ℚ → ℝ) '' ((↑) ⁻¹' V)ᶜ := fun ⟨y, _, he⟩ ↦ hx'.ne_rat y he.symm
  rw [mem_map]
  exact mem_of_superset (mem_map.mp (ht (hk.isClosed.isOpen_compl.mem_nhds hxk)))
    fun n hn ↦ hvu (by by_contra h; exact hn ⟨p n, h, hp n⟩)

/-- Rows approach irrational points in disjoint intervals shrinking to zero. -/
theorem opcRationals : ¬Space .four (OnePoint ℚ) := by
  let r (n : ℕ) : ℝ := 1 / (n + 1 : ℝ)
  have hr : StrictAnti r := fun i j h ↦ one_div_lt_one_div_of_lt
    (by positivity) (by exact_mod_cast Nat.add_lt_add_right h 1)
  choose p hp hm ht using fun n ↦ rational_rows _ _ (hr (Nat.lt_succ_self n))
  refine not_four_of_fan ∞ (fun n k ↦ (p n k : OnePoint ℚ)) ?_ ht ?_
  · intro i j m n h
    have he := OnePoint.coe_injective h
    have h' := hm i m
    rw [he] at h'
    have hij : i = j := by
      rcases lt_trichotomy i j with hlt | hlt | hlt
      · exact (not_lt_of_ge (hr.antitone hlt) (h'.1.trans (hm j n).2)).elim
      · exact hlt
      · exact (not_lt_of_ge (hr.antitone hlt) ((hm j n).1.trans h'.2)).elim
    subst j
    exact ⟨rfl, hp i he⟩
  · intro d
    have hd : Tendsto (fun i ↦ p i (d i)) atTop (𝓝 (0 : ℚ)) := by
      apply Rat.isEmbedding_coe_real.tendsto_nhds_iff.mpr
      rw [Rat.cast_zero]
      refine tendsto_of_tendsto_of_tendsto_of_le_of_le tendsto_const_nhds
        tendsto_one_div_add_atTop_nhds_zero_nat ?_ (fun i ↦ (hm i (d i)).2.le)
      exact fun i ↦ le_trans (show 0 ≤ r (i+1) by unfold r; positivity) (hm i (d i)).1.le
    let K := insert 0 (range fun i ↦ p i (d i))
    have hc : IsCompact K := hd.isCompact_insert_range
    have ho : IsOpen ((((↑) : ℚ → OnePoint ℚ) '' K)ᶜ) := by
      rw [OnePoint.isOpen_def, preimage_compl, preimage_image_eq _ OnePoint.coe_injective,
        compl_compl]
      exact ⟨fun _ ↦ hc, hc.isClosed.isOpen_compl⟩
    exact ⟨_, ho.mem_nhds (by simp),
      fun n h ↦ h ⟨_, .inr (mem_range_self n), rfl⟩⟩

open WeakHilbert in
private theorem weak_coords : Tendsto (fun k ↦ toWeakSpace ℝ H (coords k)) atTop
    (𝓝 (0 : WeakHilbert.Space)) := by
  apply riesz.isEmbedding.tendsto_nhds_iff.mpr
  apply WeakDual.tendsto_iff_forall_eval_tendsto.mpr
  intro y
  change Tendsto (fun k ↦ inner ℝ (coords k) y) atTop (𝓝 (inner ℝ (0 : H) y))
  rw [inner_zero_left]
  apply tendsto_zero_iff_norm_tendsto_zero.mpr
  have h := (coords.summable_norm_inner_sq y).tendsto_cofinite_zero
  rw [Nat.cofinite_eq_atTop] at h
  simpa [Real.sqrt_sq_eq_abs] using h.sqrt

open WeakHilbert in
/-- Rows of weakly null sequences of increasing constant norms obstruct α₄. -/
theorem weakHilbert : ¬Space .four WeakHilbert.Space := by
  let p (n k : ℕ) := ((n : ℝ) + 1) • toWeakSpace ℝ H (coords k)
  have hn (n k : ℕ) : ‖(toWeakSpace ℝ H).symm (p n k)‖ = n + 1 := by
    simp [p, norm_smul, coords.orthonormal.norm_eq_one,
      show (0 : ℝ) ≤ n + 1 by positivity]
  have hi (n : ℕ) : Injective (p n) := by
    intro i j he
    exact coords.orthonormal.linearIndependent.injective
      ((toWeakSpace ℝ H).injective (smul_right_injective _ (by positivity : (n : ℝ) + 1 ≠ 0) he))
  have ht (n : ℕ) : Tendsto (p n) atTop (𝓝 0) := by
    simpa [p] using weak_coords.const_smul ((n : ℝ) + 1)
  intro h
  have hs (n : ℕ) : Converges 0 (range (p n)) := by
    intro U hu
    have hfin : (p n ⁻¹' U)ᶜ.Finite := mem_cofinite.mp (by
      rw [Nat.cofinite_eq_atTop]
      exact ht n hu)
    exact (hfin.image (p n)).subset (by rintro _ ⟨⟨k, rfl⟩, hk⟩; exact ⟨k, hk, rfl⟩)
  obtain ⟨A, -, hc, ha, ht', hk⟩ := h.out 0 (fun n ↦ range (p n))
    (fun n ↦ ⟨countable_range _, infinite_range_of_injective (hi n), hs n⟩) (by simp)
  have hcompact : IsCompact (insert (0 : WeakHilbert.Space) A) := by
    have : Countable A := hc.to_subtype
    have : Infinite A := ha.to_subtype
    obtain ⟨e⟩ := nonempty_equiv_of_countable (α := ℕ) (β := A)
    let g : ℕ → WeakHilbert.Space := Subtype.val ∘ e
    have hg : Injective g := Subtype.val_injective.comp e.injective
    have ht'' : Tendsto g cofinite (𝓝 0) := by
      intro U hu
      exact mem_cofinite.mpr (((ht' U hu).preimage hg.injOn).subset
        fun n hn ↦ ⟨(e n).property, hn⟩)
    have he : range g = A := by simp [g, range_comp, e.surjective.range_eq]
    rw [← he]
    exact ht''.isCompact_insert_range_of_cofinite
  obtain ⟨C, hC⟩ := norm_bounded_of_isCompact hcompact
  obtain ⟨N, hN⟩ := exists_nat_gt C
  apply hk
  refine (finite_Iio N).subset ?_
  rintro n ⟨_, ⟨k,rfl⟩, hk⟩
  have hle := hC _ (.inr hk)
  rw [hn] at hle
  exact mem_Iio.mpr (by exact_mod_cast (show (n : ℝ) < N by linarith))

end TopologyByExample.Alpha
