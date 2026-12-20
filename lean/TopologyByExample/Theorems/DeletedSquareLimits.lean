/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import Mathlib.Topology.Metrizable.CompletelyMetrizable
public import Mathlib.Topology.Metrizable.Real
public import Mathlib.Order.Filter.Cofinite
import TopologyByExample.Spaces.BiconnectedGroups.Example
import Mathlib.Topology.Sequences
import Mathlib.SetTheory.Cardinal.Continuum

/-!
# A family of convergent sequences separating matchings

In a second countable completely metrizable space, every uncountable matching has a
countable part whose closure contains a matching of size continuum. On the closed set of
condensation points neither coordinate is locally constant. Mycielski's theorem applies to
equality in either coordinate.

Enumerate the resulting countable requests. For each one choose a limit pair whose coordinates
have not been used as limits before. A sequence from the request tending to this pair contributes
two countably infinite sets, one for each coordinate. Distinct limits give almost disjointness
and also allow one to check the Fréchet property at the compactification point.

Written by OpenAI Codex (GPT-6) under the direction of Evgenii Pavlov.
This file was extracted and generalised by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Cardinal Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.DeletedSquare

private theorem cofinite_range {w : ℕ → ℝ} {p : ℝ} (hw : Tendsto w atTop (𝓝 p)) :
    Tendsto (Subtype.val : range w → ℝ) cofinite (𝓝 p) := by
  rw [← comp_rangeSplitting w]
  exact hw.comp (by
    rw [← Nat.cofinite_eq_atTop];
    exact (rangeSplitting_injective w).tendsto_cofinite)

private theorem finite_meet {a b : Set ℝ} {p q : ℝ}
    (ha : Tendsto (Subtype.val : a → ℝ) cofinite (𝓝 p))
    (hb : Tendsto (Subtype.val : b → ℝ) cofinite (𝓝 q)) (hne : p ≠ q) :
    (a ∩ b).Finite := by
  by_contra h
  have : Infinite ↥(a ∩ b) := Set.Infinite.to_subtype h
  let i : ↥(a ∩ b) → a := fun x ↦ ⟨x.val, x.property.1⟩
  let j : ↥(a ∩ b) → b := fun x ↦ ⟨x.val, x.property.2⟩
  have hi : Injective i := fun _ _ e ↦ Subtype.ext (congrArg (Subtype.val : a → ℝ) e)
  have hj : Injective j := fun _ _ e ↦ Subtype.ext (congrArg (Subtype.val : b → ℝ) e)
  exact hne (tendsto_nhds_unique (ha.comp hi.tendsto_cofinite) (hb.comp hj.tendsto_cofinite))

/-- The ranges in both coordinates form an almost disjoint family with distinct limits.
The family separates infinitely many pairs in every uncountable matching. -/
private theorem assemble {I : Type} (X Y : I → ℕ → ℝ) (u v : I → ℝ)
    (hX : ∀ i, Tendsto (X i) atTop (𝓝 (u i))) (hY : ∀ i, Tendsto (Y i) atTop (𝓝 (v i)))
    (hiX : ∀ i, (range (X i)).Infinite) (hiY : ∀ i, (range (Y i)).Infinite)
    (hu : Injective u) (hv : Injective v) (huv : ∀ i j, u i ≠ v j)
    (hmatch : ∀ (ι : Type) [Uncountable ι] (x y : ι → ℝ), Injective x → Injective y →
      (∀ i, x i ≠ y i) → ∃ i : I, ∀ n : ℕ, ∃ j : ι, x j = X i n ∧ y j = Y i n) :
    ∃ A : Set (Set ℝ), (∀ a ∈ A, a.Countable ∧ a.Infinite) ∧
      (∀ a ∈ A, ∀ b ∈ A, a ≠ b → (a ∩ b).Finite) ∧
      (∀ (ι : Type) [Uncountable ι] (x y : ι → ℝ), Injective x → Injective y →
        (∀ i, x i ≠ y i) → ∃ a : A, ∃ b : A, a ≠ b ∧
          {i | x i ∈ a.val ∧ y i ∈ b.val}.Infinite) ∧
      ∃ L : A → ℝ, Injective L ∧ ∀ a : A, Tendsto (Subtype.val : a.val → ℝ) cofinite (𝓝 (L a)) := by
  let U : I ⊕ I → Set ℝ := fun i ↦ range (Sum.elim X Y i)
  let L := Sum.elim u v
  have hinj : Injective L := hu.sumElim hv huv
  have ht (i : I ⊕ I) : Tendsto (Subtype.val : U i → ℝ) cofinite (𝓝 (L i)) := by
    cases i with
    | inl i => exact cofinite_range (hX i)
    | inr i => exact cofinite_range (hY i)
  refine ⟨range U, ?_, ?_, ?_, L ∘ rangeSplitting U, hinj.comp (rangeSplitting_injective U), ?_⟩
  · rintro _ ⟨i, rfl⟩
    refine ⟨countable_range _, ?_⟩
    cases i with
    | inl i => exact hiX i
    | inr i => exact hiY i
  · rintro _ ⟨i, rfl⟩ _ ⟨j, rfl⟩ hne
    exact finite_meet (ht i) (ht j) fun h ↦ hne (congrArg U (hinj h))
  · intro ι _ x y hx hy hn
    obtain ⟨i, hi⟩ := hmatch ι x y hx hy hn
    refine ⟨⟨_, mem_range_self (.inl i)⟩, ⟨_, mem_range_self (.inr i)⟩, ?_, ?_⟩
    · intro he
      have h : range (X i) = range (Y i) := congrArg Subtype.val he
      have hf := finite_meet (cofinite_range (hX i)) (cofinite_range (hY i)) (huv i i)
      exact hiY i (by simpa [h] using hf)
    · intro hf
      apply hiX i
      apply (hf.image x).subset
      rintro _ ⟨n, rfl⟩
      obtain ⟨j, h₁, h₂⟩ := hi n
      exact ⟨j, ⟨⟨n, h₁.symm⟩, ⟨n, h₂.symm⟩⟩, h₁⟩
  · intro a
    have ha := ht (rangeSplitting U a)
    have hr : U (rangeSplitting U a) = a.val := congrFun (comp_rangeSplitting U) a
    rw [hr] at ha
    exact ha

private abbrev Plane := ℝ × ℝ

private def coord {Z : Type} (b : Bool) (p : Z × Z) : Z :=
  if b then p.2 else p.1

private theorem cont_coord {Z : Type} [TopologicalSpace Z] (b : Bool) :
    Continuous (coord (Z := Z) b) := by
  cases b
  · exact continuous_fst
  · exact continuous_snd

private def Rich (s : Set Plane) : Prop :=
  ∃ f : (ℕ → Bool) → Plane, (∀ z, f z ∈ closure s ∧ (f z).1 ≠ (f z).2) ∧
    ∀ b, Injective (coord b ∘ f)

private theorem condensation {Z : Type} [TopologicalSpace Z] [SecondCountableTopology Z]
    {s : Set Z} (hs : ¬s.Countable) :
    ∃ t ⊆ s, t.Nonempty ∧
      ∀ x ∈ closure t, ∀ U ∈ 𝓝 x, ¬(U ∩ t).Countable := by
  obtain ⟨B, hc, -, hb⟩ := exists_countable_basis Z
  let V := {U ∈ B | (U ∩ s).Countable}
  let C := ⋃ U ∈ V, U ∩ s
  have hC : C.Countable := (hc.mono (sep_subset _ _)).biUnion (fun _ h ↦ h.2)
  obtain ⟨x, hx, hn⟩ := not_subset.mp (fun h ↦ hs (hC.mono h) : ¬s ⊆ C)
  refine ⟨s \ C, sdiff_subset, ⟨x, hx, hn⟩, ?_⟩
  intro z hz U hu h
  obtain ⟨W, hw, hzw, hwU⟩ := hb.mem_nhds_iff.mp hu
  obtain ⟨p, hp, hp', hpn⟩ := mem_closure_iff.mp hz _ (hb.isOpen hw) hzw
  apply hpn
  refine mem_iUnion.mpr ⟨W, mem_iUnion.mpr ⟨⟨hw, ?_⟩, hp, hp'⟩⟩
  apply (h.union hC).mono
  intro y hy
  by_cases hyC : y ∈ C
  · exact .inr hyC
  exact .inl ⟨hwU hy.1, hy.2, hyC⟩

/-- Every uncountable matching in a second countable completely metrizable space
contains a countable sample whose closure contains a matching indexed by all
infinite binary sequences. -/
public theorem matching_sample {Z : Type} [TopologicalSpace Z] [SecondCountableTopology Z]
    [IsCompletelyMetrizableSpace Z] {ι : Type} [Uncountable ι] {x y : ι → Z}
    (hx : Injective x) (hy : Injective y) (hn : ∀ i, x i ≠ y i) :
    ∃ u : ℕ → Z × Z, range u ⊆ range (fun i ↦ (x i, y i)) ∧
      ∃ f : (ℕ → Bool) → Z × Z, (∀ z, f z ∈ closure (range u) ∧ (f z).1 ≠ (f z).2) ∧
        Injective (Prod.fst ∘ f) ∧ Injective (Prod.snd ∘ f) := by
  let v := fun i ↦ (x i, y i)
  have hv : ∀ b, Injective (coord b ∘ v) := by
    intro b
    cases b
    · exact hx
    · exact hy
  have hu : ¬(range v).Countable := by
    intro h
    have hvi : Injective v := fun i j h ↦ hx (congrArg Prod.fst h)
    exact (not_countable_univ (α := ι)) (by simpa using h.preimage hvi)
  obtain ⟨t, ht, htn, htU⟩ := condensation hu
  let K := closure t
  have vari (b : Bool) (z : K) (U : Set K) (hU : U ∈ 𝓝 z) :
      ∃ w ∈ U, coord b w.val ≠ coord b z.val := by
    obtain ⟨W, hw, hW⟩ := mem_comap.mp (show U ∈ comap Subtype.val (𝓝 z.val) by
      rwa [← nhds_subtype_eq_comap])
    by_contra! hh
    apply htU z.val z.property W hw
    apply Set.Subsingleton.countable
    rintro p ⟨hp, hp'⟩ q ⟨hq, hq'⟩
    obtain ⟨i, rfl⟩ := ht hp'
    obtain ⟨j, rfl⟩ := ht hq'
    exact congrArg v (hv b ((hh ⟨_, subset_closure hp'⟩ (hW hp)).trans
      (hh ⟨_, subset_closure hq'⟩ (hW hq)).symm))
  have : IsCompletelyMetrizableSpace K := isClosed_closure.isCompletelyMetrizableSpace
  have : PerfectSpace K := by
    constructor
    rw [preperfect_iff_nhds]
    intro z _ U hU
    obtain ⟨w, hw, hw'⟩ := vari false z U hU
    exact ⟨w, ⟨hw, mem_univ _⟩, fun he ↦ hw' (by rw [he])⟩
  let R (b : Bool) := {w : Bool → K | coord b (w false).val = coord b (w true).val}
  have hc (b : Bool) : IsClosed (R b) :=
    isClosed_eq ((cont_coord (Z := Z) b).comp (continuous_subtypeVal.comp (continuous_apply false)))
      ((cont_coord (Z := Z) b).comp (continuous_subtypeVal.comp (continuous_apply true)))
  have hnd (b : Bool) : IsNowhereDense (R b) := by
    rw [isNowhereDense_iff_forall_notMem_nhds, (hc b).closure_eq]
    intro w hw h
    let g (z : K) := fun c : Bool ↦ if c then w true else z
    have hg : Continuous g := continuous_pi fun c ↦ by
      cases c
      · exact continuous_id
      · exact continuous_const
    have he : g (w false) = w := by funext c; cases c <;> rfl
    obtain ⟨z, hz, hn⟩ := vari b (w false) (g ⁻¹' R b)
      (hg.continuousAt.preimage_mem_nhds (he.symm ▸ h))
    exact hn ((show coord b z.val = coord b (w true).val from hz).trans
      (show coord b (w false).val = coord b (w true).val from hw).symm)
  let U := {z : K | z.val.1 ≠ z.val.2}
  have ho : IsOpen U := isOpen_ne_fun continuous_subtypeVal.fst continuous_subtypeVal.snd
  have hne : U.Nonempty := by
    obtain ⟨p, hp⟩ := htn
    obtain ⟨i, rfl⟩ := ht hp
    exact ⟨⟨_, subset_closure hp⟩, hn i⟩
  obtain ⟨f, hf, -, hsep⟩ := BiconnectedGroups.mycielski_in (A := fun _ : Bool ↦ Bool)
    ho hne R hc hnd
  obtain ⟨s, hs, hst, hts⟩ := exists_countable_dense_subset t
  obtain ⟨u, rfl⟩ := hs.exists_eq_range (by
    by_contra! h
    exact htn.ne_empty (eq_empty_of_subset_empty (by simpa [h] using hts)))
  refine ⟨u, hst.trans ht, fun z ↦ (f z).val, fun z ↦
    ⟨closure_minimal hts isClosed_closure (f z).property, hf (mem_range_self _)⟩, ?_⟩
  suffices H : ∀ b, Injective (coord b ∘ fun z ↦ (f z).val) from ⟨H false, H true⟩
  intro b i j he
  by_contra hn'
  let d := fun c : Bool ↦ if c then j else i
  have hd : Injective d := by
    intro a c
    cases a <;> cases c <;> simp [d, hn', Ne.symm hn']
  exact hsep b d hd he

private abbrev Request := {s : ℕ → Plane // Rich (range s)}

private abbrev Index := (#Request).ord.ToType

private theorem index_small (i : Index) : #(Iio i) < 𝔠 := by
  have ht : #Index = #Request := Cardinal.mk_ord_toType _
  refine (Cardinal.mk_Iio_lt i (by simp [Index])).trans_le ?_
  rw [ht]
  apply (mk_le_of_injective (Subtype.val_injective : Injective (Subtype.val : Request → _))).trans
  simp [Plane, mk_prod, mk_real]

private theorem fresh_limit (r : Request) {ι : Type} (hi : #ι < 𝔠) (prior : ι → Plane) :
    ∃ p ∈ closure (range r.val), p.1 ≠ p.2 ∧
      (∀ b, coord b p ∉ range (coord b ∘ r.val)) ∧
      ∀ i b c, coord b p ≠ coord c (prior i) := by
  obtain ⟨f, hf, hj⟩ := r.property
  let S := range (Prod.fst ∘ prior) ∪ range (Prod.snd ∘ prior)
  let T := range (Prod.fst ∘ r.val) ∪ range (Prod.snd ∘ r.val)
  have hS : #S < 𝔠 := (mk_union_le _ _).trans_lt (add_lt_of_lt aleph0_le_continuum
    (mk_range_le.trans_lt hi) (mk_range_le.trans_lt hi))
  have hT : T.Countable := (countable_range _).union (countable_range _)
  have hST := (mk_union_le S T).trans_lt (add_lt_of_lt aleph0_le_continuum hS
    ((mk_le_aleph0_iff.mpr hT.to_subtype).trans_lt aleph0_lt_continuum))
  have hsmall (b : Bool) : #((coord b ∘ f) ⁻¹' (S ∪ T)) < 𝔠 := by
    refine lt_of_le_of_lt ?_ hST
    exact mk_le_of_injective (show Injective (fun j : (coord b ∘ f) ⁻¹' (S ∪ T) ↦
      (⟨(coord b ∘ f) j.val, j.property⟩ : ↥(S ∪ T))) from
      fun _ _ h ↦ Subtype.ext (hj b (congrArg Subtype.val h)))
  have he : ∃ z, ∀ b, coord b (f z) ∉ S ∪ T := by
    by_contra! h
    have H : Set.univ ⊆ (coord false ∘ f) ⁻¹' (S ∪ T) ∪ (coord true ∘ f) ⁻¹' (S ∪ T) := by
      intro z _
      obtain ⟨b, hb⟩ := h z
      cases b
      · exact .inl hb
      · exact .inr hb
    have := (mk_le_mk_of_subset H).trans_lt ((mk_union_le _ _).trans_lt
      (add_lt_of_lt aleph0_le_continuum (hsmall _) (hsmall _)))
    simp at this
  obtain ⟨z, hz⟩ := he
  refine ⟨f z, (hf z).1, (hf z).2, ?_, ?_⟩
  · rintro b ⟨n, hn⟩
    apply hz b
    right
    cases b
    · exact .inl ⟨n, hn⟩
    · exact .inr ⟨n, hn⟩
  · intro i b c hc
    apply hz b
    left
    cases c
    · exact .inl ⟨i, hc.symm⟩
    · exact .inr ⟨i, hc.symm⟩

private noncomputable def point (E : Index → Request) : Index → Plane :=
  wellFounded_lt.fix (C := fun _ : Index ↦ Plane) fun i p ↦
    (fresh_limit (E i) (index_small i) (fun j ↦ p j.val j.property)).choose

private theorem point_spec (E : Index → Request) (i : Index) :
    point E i ∈ closure (range (E i).val) ∧ (point E i).1 ≠ (point E i).2 ∧
      (∀ b, coord b (point E i) ∉ range (coord b ∘ (E i).val)) ∧
      ∀ j : Iio i, ∀ b c, coord b (point E i) ≠ coord c (point E j.val) := by
  let P (p : Plane) := p ∈ closure (range (E i).val) ∧ p.1 ≠ p.2 ∧
    (∀ b, coord b p ∉ range (coord b ∘ (E i).val)) ∧
    ∀ j : Iio i, ∀ b c, coord b p ≠ coord c (point E j.val)
  change P (point E i)
  rw [point, WellFounded.fix_eq]
  exact (fresh_limit (E i) (index_small i) (fun j ↦ point E j.val)).choose_spec

/-- Choose convergent sequences with all limits distinct so every uncountable matching
contains one of the sequences of pairs. -/
public theorem frechet_sequences :
    ∃ (I : Type) (X Y : I → ℕ → ℝ) (u v : I → ℝ),
      (∀ i, Tendsto (X i) atTop (𝓝 (u i))) ∧ (∀ i, Tendsto (Y i) atTop (𝓝 (v i))) ∧
      (∀ i, (range (X i)).Infinite) ∧ (∀ i, (range (Y i)).Infinite) ∧
      Injective u ∧ Injective v ∧ (∀ i j, u i ≠ v j) ∧
      (∀ (ι : Type) [Uncountable ι] (x y : ι → ℝ), Injective x → Injective y →
        (∀ i, x i ≠ y i) → ∃ i : I, ∀ n : ℕ, ∃ j : ι, x j = X i n ∧ y j = Y i n) := by
  obtain ⟨E⟩ := Cardinal.eq.mp (show #Index = #Request from Cardinal.mk_ord_toType _)
  choose f hf ht using fun i ↦ mem_closure_iff_seq_limit.mp (point_spec E i).1
  have conv (b : Bool) (i : Index) :
      Tendsto (coord b ∘ f i) atTop (𝓝 (coord b (point E i))) :=
    (cont_coord b).continuousAt.tendsto.comp (ht i)
  have inf (b : Bool) (i : Index) : (range (coord b ∘ f i)).Infinite := by
    intro h
    apply (point_spec E i).2.2.1 b
    have hm := h.isClosed.mem_of_tendsto (conv b i)
      (Eventually.of_forall (fun n ↦ mem_range_self n))
    obtain ⟨n, hn⟩ := hm
    obtain ⟨k, hk⟩ := hf i n
    exact ⟨k, (congrArg (coord b) hk).trans hn⟩
  have inj (b : Bool) : Injective (coord b ∘ point E) := by
    intro i j he
    rcases lt_trichotomy i j with h | h | h
    · exact ((point_spec E j).2.2.2 ⟨i, h⟩ b b he.symm).elim
    · exact h
    exact ((point_spec E i).2.2.2 ⟨j, h⟩ b b he).elim
  refine ⟨Index, fun i ↦ coord false ∘ f i, fun i ↦ coord true ∘ f i,
    coord false ∘ point E, coord true ∘ point E,
    conv false, conv true, inf false, inf true, inj false, inj true, ?_, ?_⟩
  · intro i j he
    rcases lt_trichotomy i j with h | rfl | h
    · exact (point_spec E j).2.2.2 ⟨i, h⟩ true false he.symm
    · exact (point_spec E i).2.1 he
    exact (point_spec E i).2.2.2 ⟨j, h⟩ false true he
  · intro ι _ x y hx hy hn
    obtain ⟨s, hs, g, hg, h₁, h₂⟩ := matching_sample hx hy hn
    have hr : Rich (range s) := by
      refine ⟨g, hg, ?_⟩
      rintro (_ | _)
      · exact h₁
      · exact h₂
    obtain ⟨i, hi⟩ := E.surjective ⟨s, hr⟩
    refine ⟨i, fun n ↦ ?_⟩
    have hm := hf i n
    rw [hi] at hm
    obtain ⟨j, hj⟩ := hs hm
    exact ⟨j, congrArg Prod.fst hj, congrArg Prod.snd hj⟩

/-- The family separates every uncountable matching and its members have distinct limits. -/
public theorem exists_frechet_family :
    ∃ A : Set (Set ℝ), (∀ a ∈ A, a.Countable ∧ a.Infinite) ∧
      (∀ a ∈ A, ∀ b ∈ A, a ≠ b → (a ∩ b).Finite) ∧
      (∀ (ι : Type) [Uncountable ι] (x y : ι → ℝ), Injective x → Injective y →
        (∀ i, x i ≠ y i) → ∃ a : A, ∃ b : A, a ≠ b ∧
          {i | x i ∈ a.val ∧ y i ∈ b.val}.Infinite) ∧
      ∃ L : A → ℝ, Injective L ∧ ∀ a : A, Tendsto (Subtype.val : a.val → ℝ) cofinite (𝓝 (L a)) := by
  obtain ⟨I, X, Y, u, v, hX, hY, hiX, hiY, hu, hv, huv, hm⟩ := frechet_sequences
  exact assemble X Y u v hX hY hiX hiY hu hv huv hm

end TopologyByExample.DeletedSquare
