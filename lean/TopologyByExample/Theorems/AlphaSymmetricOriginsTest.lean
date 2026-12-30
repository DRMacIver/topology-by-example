/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaSymmetricOriginsCompact
import TopologyByExample.Theorems.AlphaFrechet
public import TopologyByExample.Theorems.AlphaSymmetricTest
import all TopologyByExample.Theorems.AlphaProperties

/-!
# The α-properties of the family of lines

Project the line containing the proposed limit to the real part of the line of common
limits. Collapse every other line to one isolated point. By trimming finitely many
points from each input set we can arrange that this projection has finite fibres
on their union, and that points far from the origins in other lines occur in only
finitely many input sets. A selection on the image then lifts.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Topology TopologicalSpace

namespace TopologyByExample.Alpha.OriginLines

variable {X : Type} [TopologicalSpace X] {x : X} {k : Kind}

/-- The family of origins realizes every selection problem at the given point. -/
theorem atPoint (h : Space k (OriginLines x)) : AtPoint k x := by
  intro s hs hd
  let f := (origin : X → OriginLines x)
  have hi : Injective f := fun _ _ e ↦ congrArg idx e
  obtain ⟨A, ha, hc, hin, ht, hk⟩ := h.out (origin x) (fun n ↦ f '' s n)
    (fun n ↦ ⟨(hs n).1.image f, (hs n).2.1.image hi.injOn, converges_origin (hs n).2.2 _⟩)
    (fun he _ _ hij ↦ disjoint_image_of_injective hi (hd he hij))
  rw [← image_iUnion] at ha
  have he := image_preimage_eq_of_subset (ha.trans (image_subset_range _ _))
  refine ⟨f ⁻¹' A, (image_subset_image_iff hi).mp (by rwa [he]), hc.preimage hi,
    .of_image f (by rwa [he]), ?_, captures_image hi (by rwa [he])⟩
  intro U hu
  exact (converges_idx ht U hu).subset fun b hb ↦ ⟨⟨f b, hb.1, rfl⟩, hb.2⟩

open Classical in
/-- Keep the entire line at index `a`, collapsing all other lines. -/
private def project (a : X) (p : OriginLines x) : LimitLine x :=
  if p.idx = a then .line p.val else .pt p.idx

variable {a : X} {r : ℝ} {S : Set (OriginLines x)}

/-- The trace of a converging set on any other line is finite. -/
theorem finite_other (h : Converges (row a r) S) {b : X} (hb : b ≠ a) :
    {p ∈ S | p.idx = b}.Finite := by
  have ho := isOpen_restrict (x := x) b (isOpen_empty (X := ℝ))
  exact (h _ (ho.mem_nhds (show row a r ∈ _ from fun he ↦ (hb he.symm).elim))).subset
    fun _ hp ↦ ⟨hp.1, fun h' ↦ h' hp.2⟩

private theorem converges_project (h : Converges (row a r) S) :
    Converges (.line r : LimitLine x) (project a '' S) := by
  refine LimitLine.converges_iff.mpr ⟨fun U hu ↦ ?_, fun V hv ↦ ?_⟩
  · refine (converges_idx h U hu).subset ?_
    rintro _ ⟨⟨p, hp, he⟩, hn⟩
    simp only [project] at he
    split_ifs at he with h'
    exact ⟨⟨p, hp, LimitLine.pt.inj he⟩, hn⟩
  obtain ⟨W, hw, ho, hr⟩ := mem_nhds_iff.mp hv
  have hx := (isOpen_restrict (x := x) a ho).mem_nhds
    (show row a r ∈ _ from fun _ ↦ hr)
  refine ((h _ hx).image val).subset ?_
  rintro _ ⟨⟨p, hp, he⟩, hn⟩
  simp only [project] at he
  split_ifs at he with h'
  · have he' := LimitLine.line.inj he
    exact ⟨p, ⟨hp, fun h'' ↦ hn (hw (he' ▸ h'' h'))⟩, he'⟩

/-- It costs only finitely many points to keep the given line, discard finitely
many others and restrict the remaining lines to a common neighbourhood of zero. -/
private theorem trim (h : Converges (row a r) S) (i : X → ℕ) (hi : Injective i)
    (n : ℕ) {V : Set ℝ} (hv : V ∈ 𝓝 (0 : ℝ)) :
    (S \ {p ∈ S | p.idx ≠ a → n ≤ i p.idx ∧ p.val ∈ V}).Finite := by
  obtain ⟨W, hw, ho, hw0⟩ := mem_nhds_iff.mp hv
  have hf : {b | i b < n ∧ b ≠ a}.Finite :=
    ((finite_Iio n).preimage hi.injOn).subset fun _ hb ↦ hb.1
  have hg := hf.biUnion (t := fun b ↦ {p ∈ S | p.idx = b}) fun _ hb ↦ finite_other h hb.2
  have ht := h _ ((isOpen_tube (x := x) a ho hw0).mem_nhds (Or.inl rfl))
  refine (hg.union ht).subset fun p hp ↦ ?_
  by_cases h' : p.idx = a
  · exact (hp.2 ⟨hp.1, fun hn ↦ (hn h').elim⟩).elim
  by_cases hn : i p.idx < n
  · exact Or.inl (mem_iUnion₂.mpr ⟨p.idx, ⟨hn, h'⟩, hp.1, rfl⟩)
  exact Or.inr ⟨hp.1, fun he ↦ hp.2 ⟨hp.1, fun _ ↦ ⟨le_of_not_gt hn, hw (he.resolve_left h')⟩⟩⟩

variable {s t : ℕ → Set (OriginLines x)} {i : X → ℕ} {V : ℕ → Set ℝ}

/-- After trimming, each collapsed line contributes only finitely many points
to the union of all input sets. -/
private theorem finite_fibre (hs : ∀ n, Converges (row a r) (s n))
    (ht : ∀ n, t n ⊆ s n)
    (hv : ∀ n, ∀ p ∈ t n, p.idx ≠ a → n ≤ i p.idx ∧ p.val ∈ V n) (z : LimitLine x) :
    {p ∈ ⋃ n, t n | project a p = z}.Finite := by
  cases z with
  | line u =>
    refine (finite_singleton (row a u)).subset ?_
    rintro ⟨b, w⟩ ⟨_, he⟩
    simp only [project] at he
    split_ifs at he with h'
    · exact congrArg₂ mk h' (LimitLine.line.inj he)
  | pt b =>
    by_cases hb : b = a
    · refine finite_empty.subset ?_
      rintro p ⟨_, he⟩
      simp only [project] at he
      split_ifs at he with h'
      exact (h' ((LimitLine.pt.inj he).trans hb)).elim
    refine ((finite_Iic (i b)).biUnion (t := fun n ↦ {p ∈ s n | p.idx = b})
      fun n _ ↦ finite_other (hs n) hb).subset ?_
    rintro p ⟨hp, he⟩
    obtain ⟨n, hn⟩ := mem_iUnion.mp hp
    simp only [project] at he
    split_ifs at he with h'
    have he' := LimitLine.pt.inj he
    exact mem_iUnion₂.mpr ⟨n, he' ▸ (hv n p hn h').1, ht n hn, he'⟩

/-- The portion of a sequence of input sets above a finite set of projected values
is finite. -/
private theorem finite_over (hs : ∀ n, Converges (row a r) (s n))
    (ht : ∀ n, t n ⊆ s n)
    (hv : ∀ n, ∀ p ∈ t n, p.idx ≠ a → n ≤ i p.idx ∧ p.val ∈ V n)
    {F : Set (LimitLine x)} (hf : F.Finite) :
    ((⋃ n, t n) ∩ project a ⁻¹' F).Finite := by
  refine (hf.biUnion (t := fun z ↦ {p ∈ ⋃ n, t n | project a p = z})
    fun z _ ↦ finite_fibre hs ht hv z).subset fun p hp ↦ ?_
  exact mem_iUnion₂.mpr ⟨_, hp.2, hp.1, rfl⟩

/-- Lift a converging selection. On the distinguished line, use ordinary
convergence. On other lines there are finitely many exceptional indices, and
finitely many initial input sets whose points may lie far from zero. -/
private theorem converges_lift (hs : ∀ n, Converges (row a r) (s n))
    (ht : ∀ n, t n ⊆ s n)
    (hv : ∀ n, ∀ p ∈ t n, p.idx ≠ a → n ≤ i p.idx ∧ p.val ∈ V n)
    (hb : (𝓝 (0 : ℝ)).HasAntitoneBasis V)
    {A : Set (LimitLine x)} (ha : Converges (.line r) A) :
    Converges (row a r) ((⋃ n, t n) ∩ project a ⁻¹' A) := by
  intro U hu
  obtain ⟨W, hw, ho, hr⟩ := mem_nhds_iff.mp hu
  obtain ⟨hx, ht'⟩ := LimitLine.converges_iff.mp ha
  obtain ⟨B, hb', hf⟩ := ho.2 ⟨_, hr⟩ _ hx
  obtain ⟨N, hn⟩ := hb.mem_iff.mp hb'
  have h₁ := (ht' _ ((ho.1 a).mem_nhds hr)).image (row a : ℝ → OriginLines x)
  have h₂ := finite_over hs ht hv (hf.image (LimitLine.pt : X → LimitLine x))
  have h₃ := (finite_Iio N).biUnion (t := fun n ↦ s n \ U) fun n _ ↦ hs n _ hu
  refine (h₁.union (h₂.union h₃)).subset ?_
  rintro ⟨b, t'⟩ ⟨⟨hm, he⟩, h'⟩
  by_cases hba : b = a
  · subst b
    have hm' : LimitLine.line t' ∈ A := by simpa [project] using he
    exact Or.inl ⟨t', ⟨hm', fun hw' ↦ h' (hw hw')⟩, rfl⟩
  obtain ⟨n, ht''⟩ := mem_iUnion.mp hm
  rcases lt_or_ge n N with hlo | hhi
  · exact Or.inr (Or.inr (mem_iUnion₂.mpr ⟨n, hlo, ht n ht'', h'⟩))
  have hm' : LimitLine.pt b ∈ A := by simpa [project, hba] using he
  refine Or.inr (Or.inl ⟨hm, b, ⟨hm', fun h ↦ ?_⟩, by simp [project, hba]⟩)
  exact h' (hw (h (hn (hb.antitone hhi (hv n _ ht'' hba).2))))

/-- The transfer holds for the four properties whose input sets are allowed to
overlap. Projection may identify points of distinct input sets. -/
theorem space_iff [Countable X] (hk : k ≠ .half) :
    Space k (OriginLines x) ↔ AtPoint k x := by
  refine ⟨atPoint, fun h ↦ ⟨?_⟩⟩
  rintro ⟨a, r⟩ s hs _
  obtain ⟨i, hi⟩ := Countable.exists_injective_nat X
  obtain ⟨V, hv⟩ := (𝓝 (0 : ℝ)).exists_antitone_basis
  let t (n : ℕ) := {p ∈ s n | p.idx ≠ a → n ≤ i p.idx ∧ p.val ∈ V n}
  let u (n : ℕ) := project a '' t n
  have ht (n) : t n ⊆ s n := fun _ hp ↦ hp.1
  have ht' (n) : (s n \ t n).Finite := trim (hs n).2.2 i hi n (hv.mem n)
  have hv' (n) (p) (hp : p ∈ t n) : p.idx ≠ a → n ≤ i p.idx ∧ p.val ∈ V n := hp.2
  have hf {F : Set (LimitLine x)} (hF : F.Finite) :=
    finite_over (fun n ↦ (hs n).2.2) ht hv' hF
  have hu (n) : (u n).Countable ∧ (u n).Infinite ∧ Converges (LimitLine.line r) (u n) := by
    refine ⟨((hs n).1.mono (ht n)).image _, fun h' ↦ ?_, converges_project ?_⟩
    · exact (hs n).2.1 ((ht' n).of_sdiff ((hf h').subset fun p hp ↦
        ⟨mem_iUnion.mpr ⟨n, hp⟩, mem_image_of_mem _ hp⟩))
    exact fun U hu' ↦ ((hs n).2.2 U hu').subset (sdiff_subset_sdiff (ht n) Subset.rfl)
  obtain ⟨A, ha, -, hin, hc, hcap⟩ := (LimitLine.space_iff.mpr h).out (.line r) u hu
    (fun he ↦ (hk he).elim)
  let T := (⋃ n, t n) ∩ project a ⁻¹' A
  have hsub : T ⊆ ⋃ n, s n := inter_subset_left.trans (iUnion_mono ht)
  have hmain : A ⊆ project a '' T := by
    intro z hz
    obtain ⟨n, p, hp, rfl⟩ := mem_iUnion.mp (ha hz)
    exact ⟨p, ⟨mem_iUnion.mpr ⟨n, hp⟩, hz⟩, rfl⟩
  refine ⟨T, hsub, (countable_iUnion fun n ↦ (hs n).1).mono hsub,
    .of_image _ (hin.mono hmain), converges_lift (fun n ↦ (hs n).2.2) ht hv' hv hc, ?_⟩
  have hmo (n) : u n ∩ A ⊆ project a '' (s n ∩ T) := by
    rintro _ ⟨⟨p, hp, rfl⟩, hz⟩
    exact ⟨p, ⟨ht n hp, mem_iUnion.mpr ⟨n, hp⟩, hz⟩, rfl⟩
  cases k <;> simp only [Captures] at hcap ⊢
  · intro n
    refine ((ht' n).union (hf (hcap n))).subset fun p hp ↦ ?_
    by_cases hm : p ∈ t n
    · have hm' := mem_iUnion.mpr (show ∃ m, p ∈ t m from ⟨n, hm⟩)
      exact Or.inr ⟨hm', mem_image_of_mem _ hm, fun hn ↦ hp.2 ⟨hm', hn⟩⟩
    exact Or.inl ⟨hp.1, hm⟩
  · exact (hk rfl).elim
  · exact fun n ↦ .of_image _ ((hcap n).mono (hmo n))
  · exact hcap.mono fun n hn ↦ Set.Infinite.of_image _ ((show (u n ∩ A).Infinite from hn).mono
      (hmo n))
  · exact hcap.mono fun n hn ↦ image_nonempty.mp ((show (u n ∩ A).Nonempty from hn).mono
      (hmo n))

/-- In this construction the disjoint-input condition α₁.₅ is equivalent to α₁.
Disjointly mark the successive partial unions at different heights on each line. -/
theorem half_iff [Countable X] : Space .half (OriginLines x) ↔ AtPoint .one x := by
  refine ⟨fun h s hs _ ↦ ?_, fun h ↦ one_half ((space_iff (by nofun)).mpr h)⟩
  obtain ⟨i, hi⟩ := Countable.exists_injective_nat X
  obtain ⟨u, hu, -, ht⟩ := exists_seq_strictAnti_tendsto (0 : ℝ)
  let f (n : ℕ) (b : X) : OriginLines x := row b (u (i b + n))
  let t (n : ℕ) := ⋃ j ∈ Iic n, s j
  let v (n : ℕ) := f n '' t n
  have hf (n) : Injective (f n) := fun _ _ he ↦ congrArg idx he
  have hsub (m n : ℕ) (hm : m ≤ n) : s m ⊆ t n :=
    fun _ hp ↦ mem_iUnion₂.mpr ⟨m, hm, hp⟩
  have hc (n) : Converges x (t n) := by
    intro U hU
    refine ((finite_Iic n).biUnion (t := fun j ↦ s j \ U)
      fun j _ ↦ (hs j).2.2 U hU).subset fun b hb ↦ ?_
    obtain ⟨m, hm, hb'⟩ := mem_iUnion₂.mp hb.1
    exact mem_iUnion₂.mpr ⟨m, hm, hb', hb.2⟩
  have hv (n) : Converges (origin x : OriginLines x) (v n) := by
    intro U hU
    obtain ⟨W, hw, ho, hp⟩ := mem_nhds_iff.mp hU
    obtain ⟨V, hv, hfin⟩ := ho.2 ⟨_, hp⟩ _ (hc n)
    obtain ⟨N, hn⟩ := eventually_atTop.1 (ht.eventually hv)
    refine ((hfin.union ((finite_Iio N).preimage hi.injOn)).image (f n)).subset ?_
    rintro _ ⟨⟨b, hb, rfl⟩, h'⟩
    refine ⟨b, ?_, rfl⟩
    by_cases hb' : i b < N
    · exact Or.inr hb'
    exact Or.inl ⟨hb, fun he ↦ h' (hw (he (hn (i b + n)
      ((le_of_not_gt hb').trans (Nat.le_add_right _ _)))))⟩
  have hd : Pairwise (Disjoint on v) := by
    intro m n hmn
    refine disjoint_left.mpr ?_
    rintro _ ⟨b, _, rfl⟩ ⟨c, _, h'⟩
    have hcb : c = b := congrArg idx h'
    subst c
    exact hmn (Nat.add_left_cancel (hu.injective (congrArg val h').symm))
  obtain ⟨A, ha, hcount, -, hconv, hmany⟩ := h.out (origin x) v
    (fun n ↦ ⟨(to_countable _).image _, ((hs n).2.1.mono (hsub n n le_rfl)).image
      (hf n).injOn, hv n⟩) (fun _ ↦ hd)
  have hall (n) : (s n \ idx '' A).Finite := by
    obtain ⟨m, hm, hnm⟩ := Set.Infinite.exists_gt hmany n
    refine ((show (v m \ A).Finite from hm).image idx).subset fun b hb ↦ ?_
    exact ⟨f m b, ⟨mem_image_of_mem _ (hsub n m hnm.le hb.1),
      fun hb' ↦ hb.2 ⟨_, hb', rfl⟩⟩, rfl⟩
  refine ⟨idx '' A, ?_, hcount.image _, fun he ↦ (hs 0).2.1 ((hall 0).of_sdiff he),
    converges_idx hconv, hall⟩
  rintro _ ⟨p, hp, rfl⟩
  obtain ⟨n, b, hb, rfl⟩ := mem_iUnion.mp (ha hp)
  obtain ⟨m, _, hmb⟩ := mem_iUnion₂.mp hb
  exact mem_iUnion.mpr ⟨m, hmb⟩

end TopologyByExample.Alpha.OriginLines

namespace TopologyByExample.Alpha

/-- For an implication whose premise allows overlapping inputs it suffices to test
symmetrizable, coherent, hyperconnected Fréchet–Urysohn spaces with a countable network
and a countable compact cover. We can also require failure of well-filteredness and the
absence of a countable dispersion set. -/
theorem coherent_test_iff {k l : Kind} (hk : k ≠ .half) :
    (∀ (Y : Type) [TopologicalSpace Y], Space k Y → Space l Y) ↔
    (∀ (Y : Type) [TopologicalSpace Y] [Develop.Symmetrizable Y] [T1Space Y]
      [FrechetUrysohnSpace Y] [SigmaCompactSpace Y] [CountableNetwork Y]
      [CoherentSpace Y] [PreirreducibleSpace Y], ¬WellFilteredSpace Y →
      ¬HasCountableDispersionSet Y → Space k Y → Space l Y) := by
  refine ⟨fun h Y _ _ _ _ _ _ _ _ _ _ ↦ h Y, fun h ↦ frechet_test_iff.mpr ?_⟩
  intro Y _ _ _ _ hy
  constructor
  intro y s hs hd
  have : Develop.Symmetrizable (OriginLines y) := OriginLines.symmetrizable
  have : T1Space (OriginLines y) := Develop.t1
  have : FrechetUrysohnSpace (OriginLines y) := OriginLines.frechet
  have : SigmaCompactSpace (OriginLines y) := OriginLines.sigmaCompact
  have : CountableNetwork (OriginLines y) := OriginLines.countableNetwork
  have : CoherentSpace (OriginLines y) := OriginLines.coherent
  have : PreirreducibleSpace (OriginLines y) := OriginLines.hyperconnected (hs 0).2.1 (hs 0).2.2
  exact OriginLines.atPoint (h (OriginLines y) (OriginLines.not_wellFiltered (hs 0).2.1 (hs 0).2.2)
    (OriginLines.not_countableDispersion (hs 0).2.1 (hs 0).2.2)
    ((OriginLines.space_iff hk).mpr (hy.out y))) s hs hd

end TopologyByExample.Alpha
