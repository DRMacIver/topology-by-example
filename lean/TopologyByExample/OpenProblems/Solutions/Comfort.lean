/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.TopologicalGroups
public import TopologyByExample.OpenProblems.Opit1GeneralContinuaAlgCp
import TopologyByExample.OpenProblems.Solutions.TbeOp0276.Antichain
import TopologyByExample.OpenProblems.Solutions.TbeOp0276.Tensor
import Mathlib.Topology.Ultrafilter
import TopologyByExample.OpenProblems.Solutions.TbeOp0898.Completion
import Mathlib.GroupTheory.FreeGroup.Reduce

/-!
# The group and space preorders for ultrafilter compactness differ

We give negative answers to Comfort’s Questions 1A.4 and 1A.5 in *Open Problems
in Topology* (1990), Ch. 21, p. 318. The witness is βℕ with one weak P-point p
deleted. This is q-compact whenever no map on ℕ carries q to p. It fails to be
p-compact, as witnessed by the sequence of principal ultrafilters.

The key is to arrange that every q-compact group is p-compact despite this
obstruction. Enumerate all words in countably many generators, repeating every
word infinitely often. For each pair failing the group implication choose a
witness sequence and evaluate the words in the compact completion of its group.
Closing the diagonal image of the free group in the product gives a separable
compact group B. Write d for the word sequence in B and s for the generators.
If the q-limit of d is the p-limit of s, that pair cannot have a witness.

We choose p so that *every* point of B is a q-limit of d for some q admitting
no map to p. A maximal filter of sets with dense image gives a choice of free
ultrafilter r(x) above each point x. For each A in r(x), arbitrarily near x
there are open patches on which A belongs to every chosen ultrafilter. Average
this choice along translates of one ultrafilter u approaching the identity
through all dense open sets. For any map h on ℕ the projected ultrafilters on
an open patch may be constant principal ultrafilters. On the union of these
patches the values are determined by countably many traces on d. Outside its
closure they are free, so any weak P-point attained as their limit must occur
already on the countable dense sequence. These two cases exclude at most
continuum many weak P-points, simultaneously for all translations and all h.

The proof uses the linked matrix in LinkedFilters, the weak P-point lemmas of
TbeOp0276, and the compact completion of TbeOp0898. For background on comparing
the space and Rudin–Keisler preorders see S. García-Ferreira, *Three orderings
on β(ω) ∖ ω*, Topology Appl. 50 (1993), 199–216 (abstract consulted).

This proof was developed with Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

public noncomputable section
open Set Filter Cardinal Topology TopologicalSpace Function
namespace TopologyByExample.OpenProblems.Solutions.Comfort
open TopologyByExample.SetTheory TbeOp0276

section WeakPoints
open LinkedFilters LinkedMatrix

/-- The row construction can realize any prescribed ultrafilter on the row indices.
The linked matrix realizes every admissible pattern infinitely often on every row. -/
private theorem project_weak (e : Ground ≃ ℕ) (v : Ultrafilter ℕ) :
    ∃ p : Ultrafilter ℕ, IsWeakPUltra p ∧ p.map (Prod.fst ∘ e.symm) = v := by
  let F := (v : Filter ℕ).bind fun r ↦ map (Prod.mk r) (cofinite : Filter Node)
  have hF : Independent rowEntry F univ := by
    intro p _
    apply frequently_mem_iff_neBot.mp
    apply frequently_iff_forall_eventually_exists_and.mpr
    intro q hq
    change ∀ᶠ r in (v : Filter ℕ), {z : Node | q (r, z)}ᶜ.Finite at hq
    obtain ⟨r, hr⟩ := hq.exists
    obtain ⟨z, hz, hzq⟩ :=
      ((row_pattern_infinite r p.columns p.rows p.degree p.admissible).sdiff hr).nonempty
    exact ⟨(r,z), hz, by simpa using hzq⟩
  obtain ⟨u, hu, hOK⟩ := exists_ok_ultrafilter rowEntry (fun x y _ _ h ↦ rowEntry_mono x y h)
    row_finite_excess_intersection F hF cardinal_index
  have : Uncountable Index := aleph0_lt_mk_iff.mp
    (by rw [cardinal_index]; exact aleph0_lt_continuum)
  refine ⟨u.map e, ⟨?_, IsOKUltrafilter.exists_mem_not_mem (hOK.map_equiv e)⟩, ?_⟩
  · intro s hs
    apply hu
    change ∀ᶠ r in (v : Filter ℕ), ((e ∘ Prod.mk r) ⁻¹' s)ᶜ.Finite
    exact Eventually.of_forall fun r ↦ by
      simpa only [preimage_compl] using
        (mem_cofinite.mp hs).preimage (e.injective.comp (Prod.mk_right_injective r)).injOn
  · rw [Ultrafilter.map_map, comp_assoc, Equiv.symm_comp_self, comp_id]
    apply Ultrafilter.eq_of_le
    intro s hs
    apply hu
    change ∀ᶠ r in (v : Filter ℕ), {z : Node | r ∈ s}ᶜ.Finite
    filter_upwards [hs] with r hr
    simp [hr]

/-- No family of at most continuum many ultrafilters exhausts the weak P-points. -/
private theorem fresh_weak {ι : Type} (hι : #ι ≤ 𝔠) (bad : ι → Ultrafilter ℕ) :
    ∃ p : Ultrafilter ℕ, IsWeakPUltra p ∧ ∀ i, bad i ≠ p := by
  let e : Ground ≃ ℕ := Classical.choice (Cardinal.eq.mp
    ((Cardinal.mk_eq_aleph0 Ground).trans Cardinal.mk_nat.symm))
  have hns : ¬ Surjective fun i ↦ (bad i).map (Prod.fst ∘ e.symm) := by
    intro hs
    have h := (mk_le_of_surjective hs).trans hι
    rw [mk_ultrafilter_of_infinite, mk_nat, two_power_aleph0] at h
    exact (cantor 𝔠).not_ge h
  unfold Surjective at hns
  push Not at hns
  obtain ⟨v, hv⟩ := hns
  obtain ⟨p, hp, he⟩ := project_weak e v
  exact ⟨p, hp, fun i hi ↦ hv i (hi ▸ he)⟩

end WeakPoints

section Section
variable {B : Type} [TopologicalSpace B]

/-- A maximal filter all of whose members have dense image. -/
private theorem dense_filter (d : ℕ → B)
    (hd : ∀ U : Set B, IsOpen U → U.Nonempty → (d ⁻¹' U).Infinite) :
    ∃ F : Filter ℕ, F ≤ cofinite ∧
      Minimal (fun F : Filter ℕ ↦ ∀ S ∈ F, Dense (d '' S)) F := by
  refine zorn_ge_nonempty₀ {F : Filter ℕ | ∀ S ∈ F, Dense (d '' S)} ?_ cofinite ?_
  · intro c hc hchain y hy
    have : Nonempty c := ⟨⟨y, hy⟩⟩
    have hdir : Directed (· ≥ ·) (fun g : c ↦ g.val) := by
      intro i j
      rcases hchain.total i.property j.property with hij | hji
      · exact ⟨j, hij, le_rfl⟩
      · exact ⟨i, le_rfl, hji⟩
    refine ⟨⨅ g : c, g.val, ?_, fun z hz ↦ iInf_le (fun g : c ↦ g.val) ⟨z, hz⟩⟩
    intro S hS
    obtain ⟨g, hg⟩ := (mem_iInf_of_directed hdir S).mp hS
    exact hc g.property S hg
  · intro S hS
    rw [dense_iff_inter_open]
    intro U hU hne
    obtain ⟨n, hn, hnS⟩ := ((hd U hU hne).sdiff (mem_cofinite.mp hS)).nonempty
    exact ⟨d n, hn, n, by simpa using hnS, rfl⟩

/-- A section of the extension to βℕ can be chosen so that inverse images of
clopens have dense interior relative to their closure. -/
private theorem dense_section (d : ℕ → B)
    (hd : ∀ U : Set B, IsOpen U → U.Nonempty → (d ⁻¹' U).Infinite) :
    ∃ r : B → Ultrafilter ℕ, (∀ x, IsFreeUltrafilter (r x)) ∧
      (∀ x, Tendsto d (r x : Filter ℕ) (𝓝 x)) ∧
      ∀ A : Set ℕ, {x | A ∈ r x} ⊆ closure (interior {x | A ∈ r x}) := by
  obtain ⟨F, hF, hden, hmin⟩ := dense_filter d hd
  have aux (x : B) : ∃ u : Ultrafilter ℕ, (u : Filter ℕ) ≤ F ⊓ comap d (𝓝 x) := by
    apply exists_ultrafilter_iff.mpr
    apply inf_neBot_iff.mpr
    intro S hS T hT
    obtain ⟨U, hU, hu⟩ := hT
    obtain ⟨_, ⟨n, hn, rfl⟩, hdn⟩ := (hden S hS).inter_nhds_nonempty hU
    exact ⟨n, hn, hu hdn⟩
  choose r hr using aux
  have ht (x) : Tendsto d (r x : Filter ℕ) (𝓝 x) :=
    map_le_iff_le_comap.mpr ((hr x).trans inf_le_right)
  have hf (x) : (r x : Filter ℕ) ≤ F := (hr x).trans inf_le_left
  refine ⟨r, fun x ↦ (hf x).trans hF, ht, ?_⟩
  intro A x hx
  apply mem_closure_iff.mpr
  intro U hU hxU
  let T := A ∩ d ⁻¹' U
  have hT : T ∈ r x := inter_mem hx (ht x (hU.mem_nhds hxU))
  have hfail : ¬ ∀ S ∈ F ⊓ 𝓟 Tᶜ, Dense (d '' S) := by
    intro h
    have hl := hmin h inf_le_left
    exact compl_notMem hT (hf x (hl (mem_inf_of_right (mem_principal_self _))))
  push Not at hfail
  obtain ⟨S, hS, hs⟩ := hfail
  rw [dense_iff_inter_open] at hs
  push Not at hs
  obtain ⟨V, hV, hne, hVS⟩ := hs
  have hsub (y) (hy : y ∈ V) : T ∈ r y := by
    apply mem_of_superset (inter_mem (hf y (mem_inf_principal.mp hS))
      (show d ⁻¹' V ∈ r y from ht y (hV.mem_nhds hy)))
    intro n hn
    by_contra hnt
    exact (not_nonempty_iff_eq_empty.mpr hVS) ⟨d n, hn.2, n, hn.1 hnt, rfl⟩
  obtain ⟨y, hy⟩ := hne
  obtain ⟨n, hn, hdV⟩ := Ultrafilter.nonempty_of_mem (inter_mem (hsub y hy)
    (show d ⁻¹' V ∈ r y from ht y (hV.mem_nhds hy)))
  exact ⟨d n, hn.2, mem_interior_iff_mem_nhds.mpr
    (mem_of_superset (hV.mem_nhds hdV) fun z hz ↦ mem_of_superset (hsub z hz) inter_subset_left)⟩

/-- A fixed ultrafilter approaching a point through every dense open set. -/
private theorem through_dense (a : B) : ∃ u : Ultrafilter B,
    (u : Filter B) ≤ 𝓝 a ∧ ∀ U : Set B, IsOpen U → Dense U → U ∈ u := by
  let F : Filter B := {
    sets := {S | ∃ U : Set B, IsOpen U ∧ Dense U ∧ U ⊆ S}
    univ_sets := ⟨univ, isOpen_univ, dense_univ, Subset.rfl⟩
    sets_of_superset := by
      rintro S T ⟨U, hU, hu, huS⟩ hST
      exact ⟨U, hU, hu, huS.trans hST⟩
    inter_sets := by
      rintro S T ⟨U, hU, hu, huS⟩ ⟨V, hV, hv, hvT⟩
      exact ⟨U ∩ V, hU.inter hV, hu.inter_of_isOpen_left hv hU, inter_subset_inter huS hvT⟩ }
  have hF : (F ⊓ 𝓝 a).NeBot := by
    apply inf_neBot_iff.mpr
    rintro _ ⟨U, _, hu, hUS⟩ T hT
    exact (hu.inter_nhds_nonempty hT).mono (inter_subset_inter hUS Subset.rfl)
  obtain ⟨u, hu⟩ := exists_ultrafilter_iff.mpr hF
  exact ⟨u, hu.trans inf_le_right, fun U hU h ↦
    (hu.trans inf_le_left) (show U ∈ F from ⟨U, hU, h, Subset.rfl⟩)⟩

/-- Any pairwise disjoint family of open sets can be labelled correctly on its
union from only the traces of the sets on a countable dense sequence. -/
private def decode (d : ℕ → B) (C : ℕ → Set ℕ) (x : B) : ℕ := by
  classical
  exact if h : ∃ n, x ∈ closure (d '' C n) then h.choose else 0

private theorem decode_open {d : ℕ → B} (hd : DenseRange d) (V : ℕ → Set B)
    (ho : ∀ i, IsOpen (V i)) (hsep : ∀ i j x, x ∈ V i → x ∈ V j → i = j)
    {n : ℕ} {x : B} (hx : x ∈ V n) :
    decode d (fun i ↦ d ⁻¹' V i) x = n := by
  classical
  have hex : ∃ i, x ∈ closure (d '' (d ⁻¹' V i)) := by
    refine ⟨n, ?_⟩
    rw [image_preimage_eq_inter_range]
    exact (ho n).inter_closure ⟨hx, hd x⟩
  unfold decode
  rw [dite_eq_left hex]
  obtain ⟨y, hy, m, hm, rfl⟩ := mem_closure_iff.mp hex.choose_spec (V n) (ho n) hx
  exact hsep _ n _ hm hy

private theorem dense_or_outside (V : Set B) : Dense (V ∪ (closure V)ᶜ) := by
  apply dense_iff_inter_open.mpr
  rintro U hU ⟨x, hx⟩
  by_cases h : x ∈ closure V
  · exact (mem_closure_iff.mp h _ hU hx).mono (inter_subset_inter Subset.rfl subset_union_left)
  · exact ⟨x, hx, .inr h⟩

/-- Translate a single ultrafilter through the section. A projection h on the
naturals may be locally constant on part of the base. On that part its limit is
coded by countably many traces on d. Outside the closure of that part, it varies
among free ultrafilters and weak P-points must occur already on d. -/
private theorem avoid_projection (d : ℕ → B) (hd : DenseRange d)
    (r : B → Ultrafilter ℕ)
    (hr : ∀ A : Set ℕ, {x | A ∈ r x} ⊆ closure (interior {x | A ∈ r x}))
    (u : Ultrafilter B) (hu : ∀ U : Set B, IsOpen U → Dense U → U ∈ u)
    (p : Ultrafilter ℕ) (hp : IsWeakPUltra p)
    (hc : ∀ C, u.map (decode d C) ≠ p)
    (h : ℕ → ℕ) (hb : ∀ n, (r (d n)).map h ≠ p) (e : B ≃ₜ B) :
    (u.bind (r ∘ e)).map h ≠ p := by
  classical
  intro he
  let V (i : ℕ) := interior {x | h ⁻¹' {i} ∈ r x}
  let W := ⋃ i, V i
  have ho : IsOpen W := isOpen_iUnion fun _ ↦ isOpen_interior
  have hval (x) (i) (hx : x ∈ V i) : (r x).map h = pure i := by
    apply Ultrafilter.eq_of_le
    intro S hS
    exact mem_of_superset (show {i} ∈ (r x).map h from
      show x ∈ {z | h ⁻¹' {i} ∈ r z} from interior_subset hx)
      (singleton_subset_iff.mpr hS)
  have hsep (i j : ℕ) (x : B) (hi : x ∈ e ⁻¹' V i) (hj : x ∈ e ⁻¹' V j) : i = j :=
    Ultrafilter.pure_injective ((hval _ _ hi).symm.trans (hval _ _ hj))
  by_cases hW : e ⁻¹' W ∈ u
  · apply hc (fun i ↦ d ⁻¹' (e ⁻¹' V i))
    rw [← he]
    apply Ultrafilter.eq_of_le
    intro S hS
    change {x | S ∈ (r (e x)).map h} ∈ u at hS
    apply mem_of_superset (inter_mem hW hS)
    rintro x ⟨hx, hs⟩
    obtain ⟨i, hi⟩ := mem_iUnion.mp hx
    have hs' : S ∈ (r (e x)).map h := hs
    rw [hval _ i hi] at hs'
    change decode d (fun i ↦ d ⁻¹' (e ⁻¹' V i)) x ∈ S
    rw [decode_open hd (fun i ↦ e ⁻¹' V i)
      (fun _ ↦ isOpen_interior.preimage e.continuous) hsep (n := i) hi]
    exact hs'
  have hout : e ⁻¹' (closure W)ᶜ ∈ u := by
    rw [preimage_compl, e.preimage_closure]
    have hU := hu _ ((ho.preimage e.continuous).union isClosed_closure.isOpen_compl)
      (dense_or_outside (e ⁻¹' W))
    exact (Ultrafilter.union_mem_iff.mp hU).resolve_left hW
  have hfree (x) (hx : x ∈ (closure W)ᶜ) : IsFreeUltrafilter ((r x).map h) := by
    apply (free_or_pure _).resolve_right
    rintro ⟨n, hn⟩
    have hn' : {n} ∈ (r x).map h := by rw [hn]; simp
    exact hx (closure_mono (subset_iUnion V n) (hr (h ⁻¹' {n}) hn'))
  obtain ⟨y, hy⟩ := Ultrafilter.nonempty_of_mem hout
  obtain ⟨m, hm⟩ := hd.exists_mem_open isClosed_closure.isOpen_compl
    (show (closure W)ᶜ.Nonempty from ⟨e y, hy⟩)
  let a (n : ℕ) := if d n ∈ (closure W)ᶜ then n else m
  have ha (n : ℕ) : d (a n) ∈ (closure W)ᶜ := by unfold a; split <;> assumption
  obtain ⟨S, hS, hmiss⟩ := hp.2 (fun n ↦ (r (d (a n))).map h)
    (fun n ↦ ⟨hfree _ (ha n), hb _⟩)
  rw [← he] at hS
  change {x | h ⁻¹' S ∈ r (e x)} ∈ u at hS
  obtain ⟨z, hz, hzs⟩ := Ultrafilter.nonempty_of_mem (inter_mem hout hS)
  obtain ⟨n, hn, hns⟩ := hd.exists_mem_open
    (isClosed_closure.isOpen_compl.inter isOpen_interior)
    (mem_closure_iff.mp (hr (h ⁻¹' S) hzs) (closure W)ᶜ isClosed_closure.isOpen_compl hz)
  have hbad := hmiss n
  rw [show a n = n from ite_eq_left hn] at hbad
  exact hbad (show d n ∈ {x | h ⁻¹' S ∈ r x} from interior_subset hns)

end Section

private def groupImp (p q : BetaNatRemainder) : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G], IsTopologicalGroup G → T2Space G →
    (∀ t : ℕ → G, ∃ y : G, Tendsto t (q.val : Filter ℕ) (𝓝 y)) →
    ∀ t : ℕ → G, ∃ y : G, Tendsto t (p.val : Filter ℕ) (𝓝 y)

/-- If the implication fails, the generators and the enumerated words cannot
have the same respective limits in the compact completion of a counterexample. -/
private theorem separate {p q : BetaNatRemainder} (h : ¬groupImp p q)
    (w : ℕ → FreeGroup ℕ) :
    ∃ (K : Type) (_ : Group K) (_ : TopologicalSpace K) (_ : IsTopologicalGroup K)
      (_ : CompactSpace K) (_ : T2Space K) (f : FreeGroup ℕ →* K),
      ∀ b : K, Tendsto (fun n ↦ f (FreeGroup.of n)) (p.val : Filter ℕ) (𝓝 b) →
        Tendsto (fun n ↦ f (w n)) (q.val : Filter ℕ) (𝓝 b) → False := by
  unfold groupImp at h
  push Not at h
  obtain ⟨G, _, _, _, _, hq, t, ht⟩ := h
  have hc : CountablyCompactSpace G := by
    refine isCountablyCompact_univ_iff.mp (IsCountablyCompact.of_seq_clusterPt fun u _ ↦ ?_)
    obtain ⟨z, hz⟩ := hq u
    exact ⟨z, mem_univ _, mapClusterPt_iff_ultrafilter.mpr
      ⟨q.val, Nat.cofinite_eq_atTop ▸ q.property, hz⟩⟩
  obtain ⟨K, _, _, _, _, _, i, hi, _⟩ := TbeOp0898.exists_compact_completion G
  let F := FreeGroup.lift t
  refine ⟨K, inferInstance, inferInstance, inferInstance, inferInstance, inferInstance,
    i.comp F, fun b hp hq' ↦ ?_⟩
  obtain ⟨z, hz⟩ := hq (fun n ↦ F (w n))
  have he : b = i z := tendsto_nhds_unique hq' ((hi.continuous.tendsto z).comp hz)
  subst b
  apply ht z
  exact hi.tendsto_nhds_iff.mpr (by simpa only [MonoidHom.comp_apply, F,
    FreeGroup.lift_apply_of, comp_def] using hp)

private theorem enumerate_words : ∃ w : ℕ → FreeGroup ℕ,
    ∀ g : FreeGroup ℕ, {n | w n = g}.Infinite := by
  have : Countable (FreeGroup ℕ) := FreeGroup.toWord_injective.countable
  obtain ⟨e, he⟩ := exists_surjective_nat (FreeGroup ℕ)
  refine ⟨fun n ↦ e (Nat.unpair n).1, fun g ↦ ?_⟩
  obtain ⟨i, rfl⟩ := he g
  have hi : Injective (Nat.pair i) := by
    intro m n h
    simpa using congrArg (fun t ↦ (Nat.unpair t).2) h
  refine (infinite_range_of_injective hi).mono ?_
  rintro _ ⟨n, rfl⟩
  simp

/-- One compact group suffices to test all pairs. Take one separating coordinate
for each failing pair and close the image of the free group in their product. -/
private theorem universal_group :
    ∃ (B : Type) (_ : Group B) (_ : TopologicalSpace B) (d s : ℕ → B),
      IsTopologicalGroup B ∧ CompactSpace B ∧ T2Space B ∧
      (∀ U : Set B, IsOpen U → U.Nonempty → (d ⁻¹' U).Infinite) ∧
      ∀ (p q : BetaNatRemainder) (b : B), Tendsto s (p.val : Filter ℕ) (𝓝 b) →
        Tendsto d (q.val : Filter ℕ) (𝓝 b) → ∀ (G : Type) [Group G] [TopologicalSpace G],
        IsTopologicalGroup G → T2Space G →
        (∀ t : ℕ → G, ∃ y : G, Tendsto t (q.val : Filter ℕ) (𝓝 y)) →
        ∀ t : ℕ → G, ∃ y : G, Tendsto t (p.val : Filter ℕ) (𝓝 y) := by
  classical
  obtain ⟨w, hw⟩ := enumerate_words
  let I := {r : BetaNatRemainder × BetaNatRemainder // ¬groupImp r.1 r.2}
  choose K gk tk hk ck sk f hf using fun r : I ↦ separate r.property w
  let F : FreeGroup ℕ →* ∀ i, K i := MonoidHom.pi f
  let B := F.range.topologicalClosure
  have : CompactSpace B :=
    isCompact_iff_compactSpace.mp F.range.isClosed_topologicalClosure.isCompact
  let u : FreeGroup ℕ → B := inclusion subset_closure ∘ rangeFactorization F
  have hu : DenseRange u :=
    ((denseRange_inclusion_iff subset_closure).2 subset_rfl).comp
      rangeFactorization_surjective.denseRange (continuous_inclusion subset_closure)
  refine ⟨B, inferInstance, inferInstance, u ∘ w, u ∘ FreeGroup.of, inferInstance,
    inferInstance, inferInstance, ?_, ?_⟩
  · intro U hU hne
    obtain ⟨b, hb⟩ := hne
    obtain ⟨z, hz, g, rfl⟩ := mem_closure_iff.mp (hu b) U hU hb
    refine (hw g).mono ?_
    intro n hn
    change w n = g at hn
    change u (w n) ∈ U
    rwa [hn]
  · intro p q b hp hq
    change groupImp p q
    by_contra h
    let i : I := ⟨(p, q), h⟩
    have hcont : Continuous (fun z : B ↦ z.val i) :=
      (continuous_apply i).comp continuous_subtypeVal
    exact hf i (b.val i) ((hcont.tendsto b).comp hp) ((hcont.tendsto b).comp hq)

/-- Delete the weak P-point. Principal ultrafilters witness failure of p-compactness.
A q-limit at the missing point would give a Rudin–Keisler reduction. -/
private theorem not_space_imp {p q : BetaNatRemainder} (hp : IsWeakPUltra p.val)
    (h : ∀ f : ℕ → ℕ, q.val.map f ≠ p.val) :
    ¬ ∀ (X : Type) [TopologicalSpace X], T35Space X →
      (∀ t : ℕ → X, ∃ y : X, Tendsto t (q.val : Filter ℕ) (𝓝 y)) →
      ∀ t : ℕ → X, ∃ y : X, Tendsto t (p.val : Filter ℕ) (𝓝 y) := by
  classical
  intro H
  let X := {u : Ultrafilter ℕ // u ≠ p.val}
  have hq (t : ℕ → X) : ∃ y : X, Tendsto t (q.val : Filter ℕ) (𝓝 y) := by
    let u (n : ℕ) := (t n).val
    have hn : q.val.bind u ≠ p.val := by
      intro he
      rcases weakP_bind_cases hp he.symm with h₁ | h₂
      · obtain ⟨n, hn⟩ := Ultrafilter.nonempty_of_mem h₁
        exact (t n).property hn
      let f (n : ℕ) := if e : ∃ k, u n = pure k then e.choose else 0
      apply h f
      rw [← he]
      have hf : q.val.map f = q.val.bind fun n ↦ pure (f n) := Ultrafilter.ext fun _ ↦ Iff.rfl
      rw [hf]
      refine TbeOp0276.bind_congr (Filter.mem_of_superset h₂ fun n hn ↦ ?_)
      have e : ∃ k, u n = pure k := hn
      exact (show pure (f n) = u n by simp only [f, e, dite_true]; exact e.choose_spec.symm)
    refine ⟨⟨q.val.bind u, hn⟩, tendsto_subtype_rng.mpr ?_⟩
    change Tendsto u (q.val : Filter ℕ) (𝓝 (q.val.bind u))
    rw [Tendsto, ← Ultrafilter.coe_map, ultrafilter_converges_iff]
    exact Ultrafilter.ext fun _ ↦ Iff.rfl
  let t : ℕ → X := fun n ↦ ⟨pure n, (ne_pure_of_free p.property n).symm⟩
  obtain ⟨y, hy⟩ := H X inferInstance hq t
  exact y.property (tendsto_nhds_unique (tendsto_subtype_rng.mp hy) p.val.tendsto_pure_self)

private theorem lift_order {B : Type} [Group B] [TopologicalSpace B] [IsTopologicalGroup B]
    (d : ℕ → B) (hd : ∀ U : Set B, IsOpen U → U.Nonempty → (d ⁻¹' U).Infinite) :
    ∃ p : BetaNatRemainder, IsWeakPUltra p.val ∧ ∀ b : B,
      ∃ q : BetaNatRemainder, Tendsto d (q.val : Filter ℕ) (𝓝 b) ∧
        ∀ f : ℕ → ℕ, q.val.map f ≠ p.val := by
  obtain ⟨r, hfree, ht, hr⟩ := dense_section d hd
  obtain ⟨u, h1, hu⟩ := through_dense (1 : B)
  let I := (ℕ → Set ℕ) ⊕ ((ℕ → ℕ) × ℕ)
  have hI : #I ≤ 𝔠 := by
    unfold I
    rw [mk_sum, mk_prod, lift_id, lift_id, lift_id, lift_id, mk_nat]
    calc
      _ ≤ 𝔠 + 𝔠 * ℵ₀ := add_le_add LinkedFilters.sequences_cardinal_le
        (mul_le_mul_left selfMaps_cardinal_le _)
      _ = _ := by rw [continuum_mul_aleph0, add_eq_self aleph0_le_continuum]
  let bad : I → Ultrafilter ℕ := Sum.elim (fun C ↦ u.map (decode d C))
    (fun v ↦ (r (d v.2)).map v.1)
  obtain ⟨p, hp, hb⟩ := fresh_weak hI bad
  refine ⟨⟨p, hp.1⟩, hp, fun b ↦ ?_⟩
  let e := Homeomorph.mulLeft b
  let q := u.bind (r ∘ e)
  have hq : IsFreeUltrafilter q := by
    intro S hS
    change ∀ᶠ x in (u : Filter B), S ∈ r (e x)
    exact Eventually.of_forall fun x ↦ hfree _ hS
  have hd' : DenseRange d := by
    intro x
    apply mem_closure_iff.mpr
    intro U hU hx
    obtain ⟨n, hn⟩ := (hd U hU ⟨x, hx⟩).nonempty
    exact ⟨d n, hn, mem_range_self n⟩
  refine ⟨⟨q, hq⟩, ?_, fun f ↦ avoid_projection d hd' r hr u hu p hp
    (fun C ↦ hb (.inl C)) f (fun n ↦ hb (.inr (f, n))) e⟩
  intro S hS
  obtain ⟨U, hUS, hU, hbU⟩ := mem_nhds_iff.mp hS
  have hU' : e ⁻¹' U ∈ u :=
    h1 ((hU.preimage e.continuous).mem_nhds (show e 1 ∈ U by simpa [e] using hbU))
  change ∀ᶠ x in (u : Filter B), d ⁻¹' S ∈ r (e x)
  filter_upwards [hU'] with x hx
  exact ht _ (mem_of_superset (hU.mem_nhds hx) hUS)

open TopologicalGroups

/-- The group implication holds for a pair for which the space implication fails. -/
theorem op0689 : ¬ ComfortSpaceOrderEqualsGroupOrder := by
  intro H
  obtain ⟨B, _, _, d, s, _, _, _, hd, h⟩ := universal_group
  obtain ⟨p, hp, hq⟩ := lift_order d hd
  obtain ⟨q, hlim, hf⟩ := hq (p.val.map s).lim
  exact not_space_imp hp (q := q) hf (H p q (h p q _ (p.val.map s).le_nhds_lim hlim))

/-- The same pair rules out closed embeddings into q-compact groups. -/
theorem op2448 : ¬ ComfortClosedEmbeddingIntoQCompactGroup := by
  intro H
  apply op0689
  intro p q h X _ hX hq t
  obtain ⟨G, _, _, ht, hT, hG, f, hf⟩ := H q X hX hq
  obtain ⟨z, hz⟩ := h G ht hT hG (f ∘ t)
  obtain ⟨x, rfl⟩ := hf.isClosed_range.mem_of_tendsto hz
    (Eventually.of_forall fun n ↦ mem_range_self (t n))
  exact ⟨x, hf.tendsto_nhds_iff.mpr hz⟩

/-- Question 1A.6 is conditional on equality of the preorders. The counterexample
to 1A.4 rules out that hypothesis. No embedding theorem is asserted here. -/
theorem op3260 :
    Opit1GeneralContinuaAlgCp.ComfortSpaceOrderEqGroupOrderImpliesClosedEmbedding :=
  fun h ↦ (op0689 h).elim

end TopologyByExample.OpenProblems.Solutions.Comfort
