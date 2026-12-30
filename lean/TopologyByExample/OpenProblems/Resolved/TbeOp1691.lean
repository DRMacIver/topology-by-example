/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster, David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Opit1SetTheoretic
public import TopologyByExample.Theorems.SparseTwin005
public import Mathlib.MeasureTheory.MeasurableSpace.MeasurablyGenerated
import Mathlib.MeasureTheory.MeasurableSpace.Card
public import TopologyByExample.Axioms.Independence.Cichon
import TopologyByExample.Forcing.Cohen.Covering
import TopologyByExample.Forcing.Cohen.Luzin
import TopologyByExample.Forcing.FormulaMeta.Lib
import TopologyByExample.Forcing.FormulaMeta.Tactic
import TopologyByExample.Forcing.Sentences.Cardinals
import TopologyByExample.Forcing.Sentences.Reals
import TopologyByExample.Forcing.Principles.Meagre
import TopologyByExample.Forcing.Principles.Sentences
import Mathlib.Topology.Baire.BaireMeasurable
import TopologyByExample.Forcing.Cichon.Preparation.Extension
import all TopologyByExample.OpenProblems.Resolved.BetaNatAndUltrafilters
import all TopologyByExample.OpenProblems.Resolved.HomogeneousCompactaConsequences
import Mathlib.RingTheory.Spectrum.Prime.Topology
import Mathlib.Algebra.Ring.BooleanRing

/-!
# A Boolean obstruction to embeddings into extremally disconnected spaces

The Stone space of a σ-complete Boolean algebra has open closures of cozero sets.
An embedding into any Hausdorff extremally disconnected space would represent the
algebra as a quotient of a complete Boolean algebra. In particular the obstruction
of Dow and Vermeer applies both to arbitrary such targets and to the remainder of ℕ.

We use the product σ-algebra on ℵ₃ blocks of binary arrays. Each of its members depends
on countably many blocks. A quotient map from a complete Boolean algebra would yield
a homomorphism from a power set into this σ-algebra fixing the coordinate bits.
At each point this gives an ultrafilter on arrays truncated at a finite column.

For two blocks, compare the first columns at which these approximations fail to match
the original arrays on the finite triangle. If the first block fails earlier, tests
reading the second block just before that column recover ultrafilter limits of its rows.
When the tests on the first block have supports missing the second, the same row limits
must work for every chosen value of the second block. But for a Borel sequence of tests,
a generic triple of arrays related by tail flips has at most one member giving those
limits. Choosing two blocks with the required support exclusions and generic triples in
both directions would give a three-by-three table with at most three entries of each
orientation. The inequalities non(ℳ) = ℵ₁ and cov(ℳ) > ℵ₃ allow the simultaneous choices.

See A. Dow and J. Vermeer, *Not all σ-complete Boolean algebras are quotients of complete
Boolean algebras*, Proc. Amer. Math. Soc. 116 (1992), for the Boolean obstruction.
The argument here uses a Cohen extension and the product σ-algebra.

The cozero cover argument adapts the one by Claude Sonnet 5.6 (Anthropic's AI model)
in TbeOp0588, written under the direction of Deklan Webster. The coverage calculation
adapts Forcing.Cohen.Covering by Gemini (Google's AI model) and Forcing.Principles.Meagre
by Codex (OpenAI's AI model), both written under the direction of David R. MacIver.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

namespace TopologyByExample.OpenProblems.Resolved.TbeOp1691

open Set Cardinal Topology TopologicalSpace Function

/-- There is no Boolean epimorphism onto `B` from any Boolean algebra with all suprema. -/
@[expose] public def Obstruction (B : Type) [BooleanAlgebra B] : Prop :=
  ∀ (C : Type) [BooleanAlgebra C], (∀ S : Set C, ∃ c, IsLUB S c) →
    ∀ q : BoundedLatticeHom C B, ¬ Surjective q

variable {X Y B : Type} [TopologicalSpace X] [TopologicalSpace Y] [BooleanAlgebra B]

private theorem complete [ExtremallyDisconnected Y] (S : Set (Clopens Y)) :
    ∃ U, IsLUB S U := by
  let O : Set Y := ⋃ U ∈ S, (U : Set Y)
  have ho : IsOpen O := isOpen_biUnion fun U _ ↦ U.isOpen
  refine ⟨⟨closure O, isClosed_closure, ExtremallyDisconnected.open_closure O ho⟩,
    fun U hu ↦ ?_, fun V hv ↦ ?_⟩
  · exact fun _ hx ↦ subset_closure (mem_iUnion₂.mpr ⟨U, hu, hx⟩)
  · exact closure_minimal (iUnion₂_subset fun _ hu ↦ hv hu) V.isClosed

private def restrict {e : X → Y} (he : IsEmbedding e) :
    BoundedLatticeHom (Clopens Y) (Clopens X) where
  toFun U := ⟨e ⁻¹' (U : Set Y), U.isClopen.preimage he.continuous⟩
  map_sup' _ _ := rfl
  map_inf' _ _ := rfl
  map_bot' := rfl
  map_top' := rfl

private theorem onto [CompactSpace X] [T2Space Y] [ExtremallyDisconnected Y]
    {e : X → Y} (he : IsEmbedding e) : Surjective (restrict he) := by
  intro K
  have hs := K.isClosed.isCompact.image he.continuous
  have ht := K.isOpen.isClosed_compl.isCompact.image he.continuous
  obtain ⟨U, V, hu, hv, hsu, htv, hd⟩ := SeparatedNhds.of_isCompact_isCompact hs ht
    (disjoint_image_of_injective he.injective disjoint_compl_right)
  refine ⟨⟨closure U, isClosed_closure, ExtremallyDisconnected.open_closure U hu⟩,
    Clopens.ext (Subset.antisymm (fun x hx ↦ ?_) (fun x hx ↦ ?_))⟩
  · by_contra hn
    exact disjoint_left.mp (hd.closure_left hv) hx (htv (mem_image_of_mem _ hn))
  · exact subset_closure (hsu (mem_image_of_mem _ hx))

private abbrev Spec (B : Type) [BooleanAlgebra B] := PrimeSpectrum (AsBoolRing B)

private noncomputable def stone : B ≃o Clopens (Spec B) :=
  OrderIso.trans
    { toEquiv :=
        { toFun := fun b ↦ ⟨toBoolRing b, BooleanRing.isIdempotentElem _⟩
          invFun := fun x ↦ ofBoolRing x.val
          left_inv := fun _ ↦ rfl
          right_inv := fun _ ↦ rfl }
      map_rel_iff' := fun {_ _} ↦ ofBoolRing_le_ofBoolRing_iff.symm }
    PrimeSpectrum.isIdempotentElemEquivClopens

private theorem zero : ZeroDimensionalSpace (Spec B) := by
  refine ZeroDimensionalSpace.of_isTopologicalBasis ?_ PrimeSpectrum.isTopologicalBasis_basic_opens
  rintro _ ⟨b, rfl⟩
  exact (stone (ofBoolRing b)).isClopen

private theorem cover [CompactSpace X] [ZeroDimensionalSpace X] (f : C(X, ℝ)) :
    ∃ T : Set (Clopens X), T.Countable ∧ {x | f x ≠ 0} = ⋃ a ∈ T, (a : Set X) := by
  have h : ∀ n : ℕ, ∃ t : Finset (Clopens X), (∀ a ∈ t, (a : Set X) ⊆ {x | f x ≠ 0}) ∧
      {x | 1 / ((n : ℝ) + 1) ≤ |f x|} ⊆ ⋃ a ∈ t, (a : Set X) := by
    intro n
    have hK : IsCompact {x | 1 / ((n : ℝ) + 1) ≤ |f x|} :=
      (isClosed_le continuous_const (map_continuous f).abs).isCompact
    have hopen : IsOpen {x | f x ≠ 0} := isOpen_ne_fun (map_continuous f) continuous_const
    obtain ⟨t, ht⟩ := hK.elim_finite_subcover
      (fun a : {a : Clopens X // (a : Set X) ⊆ {x | f x ≠ 0}} ↦ (a.val : Set X))
      (fun a ↦ a.val.isOpen) (by
        intro x hx
        have hx0 : f x ≠ 0 := by
          intro h0
          have : 1 / ((n : ℝ) + 1) ≤ 0 := by simpa [h0] using hx
          exact absurd this (not_le.2 Nat.one_div_pos_of_nat)
        obtain ⟨a, ha, hxa, hsub⟩ :=
          isTopologicalBasis_isClopen.exists_subset_of_mem_open hx0 hopen
        exact mem_iUnion.2 ⟨⟨⟨a, ha⟩, hsub⟩, hxa⟩)
    classical
    refine ⟨t.image Subtype.val, fun a ha ↦ ?_, fun x hx ↦ ?_⟩
    · obtain ⟨b, -, rfl⟩ := Finset.mem_image.1 ha
      exact b.property
    · obtain ⟨b, hb, hxb⟩ := mem_iUnion₂.1 (ht hx)
      exact mem_iUnion₂.2 ⟨b.val, Finset.mem_image_of_mem _ hb, hxb⟩
  choose t ht hcov using h
  refine ⟨⋃ n, (t n : Set (Clopens X)), countable_iUnion fun n ↦ (t n).countable_toSet, ?_⟩
  refine Subset.antisymm (fun x hx ↦ ?_) (iUnion₂_subset fun a ha ↦ ?_)
  · obtain ⟨n, hn⟩ := exists_nat_one_div_lt (abs_pos.2 hx)
    obtain ⟨a, ha, hxa⟩ := mem_iUnion₂.1 (hcov n hn.le)
    exact mem_iUnion₂.2 ⟨a, mem_iUnion.2 ⟨n, ha⟩, hxa⟩
  · obtain ⟨n, hn⟩ := mem_iUnion.1 ha
    exact ht n a hn

private theorem basic (hs : ∀ S : Set B, S.Countable → ∃ b, IsLUB S b)
    (U : Set (Spec B)) (hu : IsCozeroSet U) : IsOpen (closure U) := by
  have := zero (B := B)
  obtain ⟨f, rfl⟩ := hu
  obtain ⟨T, hT, ht⟩ := cover f
  obtain ⟨b, hb⟩ := hs (stone.symm '' T) (hT.image _)
  have h : IsLUB T (stone b) := by
    simpa only [image_image, OrderIso.apply_symm_apply, image_id'] using
      stone.isLUB_image'.mpr hb
  rw [ht]
  suffices closure (⋃ a ∈ T, (a : Set (Spec B))) = (stone b : Set (Spec B)) by
    rw [this]
    exact (stone b).isOpen
  refine Subset.antisymm (closure_minimal (iUnion₂_subset fun _ ha ↦ h.1 ha)
    (stone b).isClosed) fun x hx ↦ ?_
  by_contra hn
  obtain ⟨V, hv, hxv, hsub⟩ :=
    isTopologicalBasis_isClopen.exists_subset_of_mem_open hn isClosed_closure.isOpen_compl
  have hv' : IsClopen V := hv
  have hle : (⟨Vᶜ, hv'.compl⟩ : Clopens (Spec B)) ∈ upperBounds T :=
    fun a ha y hy hyv ↦ hsub hyv (subset_closure (mem_iUnion₂.mpr ⟨a, ha, hy⟩))
  exact h.2 hle hx hxv

private theorem weight (hc : #B = 𝔠) : topWeight (Spec B) = 𝔠 := by
  have := zero (B := B)
  have hm : #(Clopens (Spec B)) = 𝔠 := (mk_congr stone.toEquiv).symm.trans hc
  refine le_antisymm ?_ (le_of_not_gt fun hn ↦ ?_)
  · have hB : IsTopologicalBasis {s : Set (Spec B) | IsClopen s} := isTopologicalBasis_isClopen
    have hw : topWeight (Spec B) ≤ #{s : Set (Spec B) | IsClopen s} :=
      csInf_le (OrderBot.bddBelow _) ⟨_, hB, rfl⟩
    refine hw.trans ?_
    exact (mk_le_of_injective (f := fun s : {s : Set (Spec B) | IsClopen s} ↦
      (⟨s.val, s.property⟩ : Clopens (Spec B))) fun _ _ h ↦
        Subtype.ext (congrArg (fun a : Clopens (Spec B) ↦ a.carrier) h)).trans hm.le
  · have hb := Solutions.AgySetTheoryWave12D2.mk_clopens_le_of_topWeight
      (X := Spec B) (le_max_left ℵ₀ (topWeight (Spec B))) (le_max_right _ _)
    exact (max_lt_iff.mpr ⟨aleph0_lt_continuum, hn⟩).not_ge (hm.ge.trans hb)

private theorem no_embedding (ho : Obstruction B) [T2Space Y] [ExtremallyDisconnected Y]
    {e : Spec B → Y} (he : IsEmbedding e) : False := by
  let q : BoundedLatticeHom (Clopens Y) B :=
    { toFun := fun U ↦ stone.symm (restrict he U)
      map_sup' := fun U V ↦ by rw [map_sup, map_sup]
      map_inf' := fun U V ↦ by rw [map_inf, map_inf]
      map_bot' := by rw [map_bot, map_bot]
      map_top' := by rw [map_top, map_top] }
  exact ho _ complete q (stone.symm.surjective.comp (onto he))

open Opit1SetTheoretic

/-- The Boolean obstruction refutes Dow's embedding statement, with no weight requirement. -/
public theorem negative_of_obstruction (hs : ∀ S : Set B, S.Countable → ∃ b, IsLUB S b)
    (ho : Obstruction B) : ¬ DowCompactBasicallyDisconnectedEmbedsEd := by
  intro h
  have := zero (B := B)
  obtain ⟨Y, t, e, ht, hd, he⟩ := h (Spec B) inferInstance inferInstance (basic hs)
  exact no_embedding ho he

/-- With cardinality continuum the same obstruction gives the compactum of TBE-OP-2555. -/
public theorem positive_of_obstruction (hs : ∀ S : Set B, S.Countable → ∃ b, IsLUB S b)
    (ho : Obstruction B) (hc : #B = 𝔠) :
    HartVanMillBasicallyDisconnectedWeightCNotInBetaNatRemainder := by
  have := zero (B := B)
  refine ⟨Spec B, inferInstance, inferInstance, inferInstance, weight hc, basic hs, ?_⟩
  rintro ⟨e, he⟩
  have := HomogeneousCompactaConsequences.ultrafilter_extremallyDisconnected ℕ
  exact no_embedding ho (IsEmbedding.subtypeVal.comp he)

open CardinalCharacteristics Filter

private abbrev A := ℕ → ℕ → Bool
private abbrev Param := ℕ → ℕ × (Fin 3 → Bool)
private abbrev Z := Param × A

private def act (d : Param) (t : Fin 3) (a : A) : A :=
  fun k n ↦ if (d k).1 ≤ n ∧ (d k).2 t then !(a k n) else a k n

private def arr (z : Z) (t : Fin 3) : A := act z.1 t z.2

private theorem cont_arr (t : Fin 3) : Continuous (fun z ↦ arr z t) := by
  refine continuous_pi fun k ↦ continuous_pi fun n ↦ ?_
  let f (a : (ℕ × (Fin 3 → Bool)) × Bool) : Bool :=
    if a.1.1 ≤ n ∧ a.1.2 t then !a.2 else a.2
  have hc : Continuous (fun z : Z ↦ (z.1 k, z.2 k n)) := by fun_prop
  exact (continuous_of_discreteTopology (f := f)).comp hc

private def swap (t : Fin 3) : Z ≃ₜ Z where
  toFun z := (z.1, arr z t)
  invFun z := (z.1, arr z t)
  left_inv z := by
    refine Prod.ext rfl ?_
    funext k n
    simp only [arr, act]
    split <;> simp
  right_inv z := by
    refine Prod.ext rfl ?_
    funext k n
    simp only [arr, act]
    split <;> simp
  continuous_toFun := continuous_fst.prodMk (cont_arr t)
  continuous_invFun := continuous_fst.prodMk (cont_arr t)

private theorem fresh {U : Set Z} (ho : IsOpen U) {z : Z} (hz : z ∈ U) :
    ∃ k : ℕ, ∀ v, (update z.1 k v, z.2) ∈ U := by
  have h : {p : Param | (p, z.2) ∈ U} ∈ 𝓝 z.1 :=
    (continuous_id.prodMk continuous_const).continuousAt (ho.mem_nhds hz)
  rw [nhds_pi, mem_pi'] at h
  obtain ⟨I, t, ht, hs⟩ := h
  obtain ⟨k, hk⟩ := Infinite.exists_notMem_finset I
  refine ⟨k, fun v ↦ hs fun i hi ↦ ?_⟩
  rw [update_of_ne (show i ≠ k from fun e ↦ hk (e ▸ hi))]
  exact mem_of_mem_nhds (ht i)

private theorem crowded : ¬ HasIsolatedPoint Z := by
  rintro ⟨z, hz⟩
  obtain ⟨k, h⟩ := fresh hz (mem_singleton z)
  have he := congrArg (fun w : Z ↦ (w.1 k).1)
    (mem_singleton_iff.mp (h ((z.1 k).1 + 1, fun _ ↦ false)))
  simp at he

private def Clash (h : ℕ → Set A) (z : Z) (t s : Fin 3) : Prop :=
  ∃ k, ¬ ((arr z t ∈ h k ↔ arr z s ∈ h k) ↔ (z.1 k).2 t = (z.1 k).2 s)

private theorem stable (h : Set A) (ho : IsOpen h) :
    ∀ᶠ a in residual A, ∀ᶠ b in 𝓝 a, b ∈ h ↔ a ∈ h := by
  filter_upwards [residual_of_dense_open
    (ho.union isClosed_closure.isOpen_compl)
    (show Dense (h ∪ (closure h)ᶜ) by
      intro a
      by_cases ha : a ∈ closure h
      · exact closure_mono subset_union_left ha
      exact subset_closure (Or.inr ha))] with a ha
  rcases ha with ha | ha
  · filter_upwards [ho.mem_nhds ha] with b hb using iff_of_true hb ha
  · filter_upwards [isClosed_closure.isOpen_compl.mem_nhds ha] with b hb using
      iff_of_false (fun h ↦ hb (subset_closure h)) (fun h ↦ ha (subset_closure h))

private theorem pull (t : Fin 3) : Tendsto (fun z ↦ arr z t) (residual Z) (residual A) :=
  tendsto_residual_of_isOpenMap (cont_arr t) (isOpenMap_snd.comp (swap t).isOpenMap)

/-- At a fresh row, first fix both open-set decisions away from their boundaries.
Then move the flip far enough out to preserve both decisions, choosing the flip
to disagree with their parity. -/
private theorem clash_dense (h : ℕ → Set A) (ho : ∀ k, IsOpen (h k))
    {t s : Fin 3} (hne : t ≠ s) : Dense (interior {z | Clash h z t s}) := by
  classical
  rw [dense_iff_inter_open]
  rintro U hu ⟨z, hz⟩
  obtain ⟨V, T, hv, ht, hzv, hzt, hsub⟩ := isOpen_prod_iff.mp hu z.1 z.2 hz
  obtain ⟨I, u, hi, hvu⟩ := isOpen_pi_iff.mp hv z.1 hzv
  obtain ⟨k, hk⟩ := Infinite.exists_notMem_finset I
  let W := ((I : Set ℕ).pi u ×ˢ T) ∩ {w : Z | w.1 k = (0, fun _ ↦ false)}
  have hw : IsOpen W := ((isOpen_set_pi I.finite_toSet
    (fun i h ↦ (hi i h).1)).prod ht).inter
      (IsOpen.preimage (f := fun z : Z ↦ z.1 k) (by fun_prop)
        (isOpen_discrete {(0, fun _ : Fin 3 ↦ false)}))
  have hm {p : Param} (hp : p ∈ (I : Set ℕ).pi u) (a) : update p k a ∈ (I : Set ℕ).pi u := by
    intro i h
    rw [update_of_ne (show i ≠ k from fun e ↦ hk (e ▸ h))]
    exact hp i h
  have hn : W.Nonempty :=
    ⟨(update z.1 k (0, fun _ ↦ false), z.2), ⟨hm (fun i h ↦ (hi i h).2) _, hzt⟩, update_self _ _ _⟩
  have hr : ∀ᶠ w in residual Z, ∀ i : Fin 3,
      ∀ᶠ a in 𝓝 (arr w i), a ∈ h k ↔ arr w i ∈ h k :=
    eventually_all.mpr fun i ↦ (pull i).eventually (stable _ (ho k))
  obtain ⟨w, hw', hmem⟩ := (dense_of_mem_residual hr).exists_mem_open hw hn
  let b : Fin 3 → Bool := fun i ↦
    decide (i = t ∧ (arr w t ∈ h k ↔ arr w s ∈ h k))
  let v (m : ℕ) : Z := (update w.1 k (m, b), w.2)
  have hlim (i : Fin 3) : Tendsto (fun m ↦ arr (v m) i) atTop (𝓝 (arr w i)) := by
    refine tendsto_pi_nhds.mpr fun j ↦ tendsto_pi_nhds.mpr fun n ↦ ?_
    refine tendsto_const_nhds.congr' ?_
    filter_upwards [eventually_gt_atTop n] with m hm
    by_cases e : j = k
    · subst j
      have he : w.1 k = (0, fun _ ↦ false) := hmem.2
      simp [arr, act, v, he, hm.not_ge]
    · simp [arr, act, v, e]
  have ht (i : Fin 3) : ∀ᶠ m in atTop, ∀ᶠ q in 𝓝 (v m), arr q i ∈ h k ↔ arr w i ∈ h k :=
    ((hlim i).eventually (eventually_eventually_nhds.mpr (hw' i))).mono fun m hm ↦
      (cont_arr i).continuousAt.eventually hm
  obtain ⟨m, ht', hs'⟩ := ((ht t).and (ht s)).exists
  refine ⟨v m, ?_, mem_interior_iff_mem_nhds.mpr ?_⟩
  · exact hsub ⟨hvu (hm hmem.1.1 _), hmem.1.2⟩
  · have he : ∀ᶠ q in 𝓝 (v m), q.1 k = (m, b) :=
      (show Continuous (fun q : Z ↦ q.1 k) by fun_prop).continuousAt.eventually
        ((isOpen_discrete {(m, b)}).mem_nhds (show (v m).1 k = (m, b) from update_self _ _ _))
    filter_upwards [ht', hs', he] with q qt qs qe
    refine ⟨k, ?_⟩
    simp [qt, qs, qe, b, Ne.symm hne]

private theorem clash_generic (h : ℕ → Set A) (hm : ∀ k, MeasurableSet (h k)) :
    ∀ᶠ z in residual Z, ∀ t s, t ≠ s → Clash h z t s := by
  choose u hu he using fun k ↦ (hm k).residualEq_isOpen
  have hgood : ∀ᶠ z in residual Z, ∀ t k, arr z t ∈ h k ↔ arr z t ∈ u k :=
    eventually_all.mpr fun t ↦ eventually_countable_forall.mpr fun k ↦
      (pull t).eventually (he k).mem_iff
  refine eventually_all.mpr fun t ↦ eventually_all.mpr fun s ↦ ?_
  by_cases hne : t = s
  · exact Eventually.of_forall fun _ h ↦ (h hne).elim
  filter_upwards [hgood, residual_of_dense_open isOpen_interior
    (clash_dense u hu hne)] with z he' hc _
  obtain ⟨k, hk⟩ := interior_subset hc
  exact ⟨k, by rwa [he', he']⟩

private instance : PolishSpace Z := { }

private theorem small (h : meagreUniformityNumber = ℵ₁) :
    ∃ S : Set Z, #S ≤ ℵ₁ ∧ ¬IsMeagre S := by
  have hn : Set.Nonempty {κ | ∃ S : Set Z, ¬ IsMeagre S ∧ #S = κ} :=
    ⟨_, univ, not_isMeagre_of_isOpen isOpen_univ univ_nonempty, rfl⟩
  obtain ⟨S, hs, he⟩ := csInf_mem hn
  exact ⟨S, ((he.trans (meagreUniformityNumberOf_eq_baire Z crowded)).trans h).le, hs⟩

private theorem common {ι : Type} (h : #ι < meagreCoveringNumber)
    {P : ι → Z → Prop} (hp : ∀ i, ∀ᶠ z in residual Z, P i z) :
    ∃ z, ∀ i, P i z := by
  let bad (i : ι) := {z | ¬ P i z}
  have hb : ∀ i, IsMeagre (bad i) := fun i ↦ by
    rw [IsMeagre, show (bad i)ᶜ = {z | P i z} by ext; simp [bad]]
    exact hp i
  by_contra! hn
  apply sUnion_ne_univ_of_mk_lt_meagreCoveringNumber_polish crowded (ℱ := range bad)
    (by rintro _ ⟨i, rfl⟩; exact hb i) (mk_range_le.trans_lt h)
  exact eq_univ_of_forall fun z ↦ by
    obtain ⟨i, hi⟩ := hn z
    exact mem_sUnion.mpr ⟨_, mem_range_self i, hi⟩

private theorem prod_bound {ι κ : Type} {κ' : Cardinal.{0}} (hl : ℵ₀ ≤ κ')
    (hi : #ι ≤ κ') (hk : #κ ≤ κ') : #(ι × κ) ≤ κ' := by
  rw [mk_prod, lift_id, lift_id]
  exact (mul_le_mul' hi hk).trans (Cardinal.mul_eq_self hl).le

private abbrev Ω (I : Type) := I → A
private abbrev D (I : Type) := Ω I × ℕ
private abbrev Baire (I : Type) := {s : Set (Ω I) // MeasurableSet s}

variable {I : Type}

private theorem complete_baire (S : Set (Baire I)) (hs : S.Countable) : ∃ b, IsLUB S b := by
  have : Countable S := hs.to_subtype
  refine ⟨⟨⋃ a : S, a.val.val, MeasurableSet.iUnion fun a ↦ a.val.property⟩, ?_, ?_⟩
  · exact fun a ha ↦ subset_iUnion (fun t : S ↦ t.val.val) ⟨a, ha⟩
  · exact fun b hb ↦ iUnion_subset fun a ↦ hb a.property

private theorem supp (s : Baire I) :
    ∃ J : Set I, J.Countable ∧ ∀ a b : Ω I, EqOn a b J → (a ∈ s.val ↔ b ∈ s.val) := by
  let p (s : Set (Ω I)) := ∃ J : Set I, J.Countable ∧
    ∀ a b : Ω I, EqOn a b J → (a ∈ s ↔ b ∈ s)
  obtain ⟨s, hs⟩ := s
  change @MeasurableSet (Ω I) MeasurableSpace.pi s at hs
  rw [MeasurableSpace.pi_eq_generateFrom_projections] at hs
  refine MeasurableSpace.generateFrom_induction _ (fun s _ ↦ p s) ?_ ?_ ?_ ?_ _ hs
  · rintro _ ⟨i, V, -, rfl⟩ _
    refine ⟨{i}, countable_singleton _, fun a b h ↦ ?_⟩
    exact iff_of_eq (congrArg (· ∈ V) (h (mem_singleton i)))
  · exact ⟨∅, countable_empty, fun _ _ _ ↦ Iff.rfl⟩
  · rintro t _ ⟨J, hj, h⟩
    exact ⟨J, hj, fun a b hab ↦ not_congr (h a b hab)⟩
  · intro t _ h
    unfold p at h
    choose J hj he using h
    refine ⟨⋃ i, J i, countable_iUnion hj, fun a b e ↦ ?_⟩
    simp only [mem_iUnion]
    exact exists_congr fun i ↦ he i a b (e.mono (subset_iUnion _ i))

private abbrev Index (I : Type) := I × ℕ × ℕ

private def bit (w : D I) (c : Index I) : Bool :=
  if c.2.2 < w.2 then w.1 c.1 c.2.1 c.2.2 else false

private def cyl (c : Index I) (b : Bool) : Baire I :=
  ⟨{a | a c.1 c.2.1 c.2.2 = b},
    (show Measurable (fun x : Ω I ↦ x c.1 c.2.1 c.2.2) by fun_prop) (measurableSet_singleton b)⟩

private theorem lifted {C : Type} [CompleteBooleanAlgebra C]
    (q : BoundedLatticeHom C (Baire I)) (hq : Surjective q) :
    ∃ g : BoundedLatticeHom (Set (D I)) (Baire I),
      ∀ c b, cyl c b ≤ g {w | bit w c = b} := by
  classical
  choose c hc using fun i ↦ hq (cyl i true)
  let f (p : Index I × Bool) := if p.2 then c p.1 else (c p.1)ᶜ
  let a (p : Index I × Bool) := {w : D I | bit w p.1 = p.2}
  have hf (p) : q (f p) = cyl p.1 p.2 := by
    rcases p with ⟨i, _ | _⟩
    · change q (c i)ᶜ = cyl i false
      rw [map_compl', hc]
      apply Subtype.ext
      ext x
      change (¬ x i.1 i.2.1 i.2.2 = true) ↔ x i.1 i.2.1 i.2.2 = false
      simp
    · exact hc i
  have bound (s : Finset (Index I × Bool)) (h : s.inf a = ⊥) : s.inf f = ⊥ := by
    by_cases he : ∃ i, (i, true) ∈ s ∧ (i, false) ∈ s
    · obtain ⟨i, h1, h2⟩ := he
      have ht : s.inf f ≤ c i := Finset.inf_le h1
      have hf' : s.inf f ≤ (c i)ᶜ := Finset.inf_le h2
      exact bot_unique ((le_inf ht hf').trans inf_compl_eq_bot.le)
    let x : Ω I := fun i k n ↦ decide (((i, k, n), true) ∈ s)
    let N := s.sup fun p ↦ p.1.2.2
    have hall : ∀ p ∈ s, (x, N + 1) ∈ a p := by
      rintro ⟨i, b⟩ hi
      have hlt : i.2.2 < N + 1 := Nat.lt_succ_of_le (Finset.le_sup (f := fun p ↦ p.1.2.2) hi)
      change bit (x, N + 1) i = b
      simp only [bit, hlt, ite_true, x]
      cases b
      · exact decide_eq_false fun e ↦ he ⟨i, e, hi⟩
      exact decide_eq_true hi
    have hm : {(x, N + 1)} ≤ s.inf a :=
      Finset.le_inf fun p hp ↦ singleton_subset_iff.mpr (hall p hp)
    rw [h] at hm
    exact False.elim (hm (mem_singleton _))
  obtain ⟨g, hg⟩ := Forcing.Preparation.extend_finite a f bound
  exact ⟨q.comp g, fun i b ↦ (hf (i, b)).ge.trans (OrderHomClass.mono q (hg _))⟩

private structure Rep (I : Type) where
  g : BoundedLatticeHom (Set (D I)) (Baire I)
  bits : ∀ c b, cyl c b ≤ g {w | bit w c = b}

namespace Rep

variable (R : Rep I)

private def U (a : Ω I) : Ultrafilter (D I) :=
  Ultrafilter.ofComplNotMemIff
    { sets := {s | a ∈ (R.g s).val}
      univ_sets := by
        change a ∈ (R.g ⊤).val
        rw [TopHomClass.map_top]
        trivial
      sets_of_superset := fun {s t} ha hst ↦
        (show (R.g s).val ⊆ (R.g t).val from OrderHomClass.mono R.g hst) ha
      inter_sets := fun {s t} ha hb ↦ by
        change a ∈ (R.g (s ⊓ t)).val
        rw [InfHomClass.map_inf]
        exact ⟨ha, hb⟩ } fun s ↦ by
    change a ∉ (R.g sᶜ).val ↔ a ∈ (R.g s).val
    rw [map_compl']
    exact not_not

private theorem agrees (a : Ω I) (i : I) (k n : ℕ) :
    ∀ᶠ w in (R.U a : Filter (D I)), bit w (i, k, n) = a i k n :=
  (show (cyl (i, k, n) (a i k n)).val ⊆
    (R.g {w | bit w (i, k, n) = a i k n}).val from R.bits _ _) rfl

private def pad (x : A) : A
  | 0 => fun _ ↦ true
  | k + 1 => x k

private def Fail (i : I) (x : A) (w : D I) (n : ℕ) : Prop :=
  w.2 ≤ n ∨ ∃ k ≤ n, bit w (i, k + 1, n) ≠ x k n

private theorem fails (i : I) (x : A) (w : D I) : ∃ n, Fail i x w n :=
  ⟨w.2, Or.inl le_rfl⟩

open Classical in
private noncomputable def cutoff (i : I) (x : A) (w : D I) :=
  Nat.find (fails i x w)

private theorem late {a : Ω I} {i : I} {x : A} (ha : a i = pad x) (N : ℕ) :
    ∀ᶠ w in (R.U a : Filter (D I)), N < cutoff i x w := by
  classical
  have hl : ∀ᶠ w in (R.U a : Filter (D I)), N < w.2 := by
    filter_upwards [R.agrees a i 0 N] with w hw
    by_contra hn
    simp [bit, hn, ha, pad] at hw
  have ht : ∀ᶠ w in (R.U a : Filter (D I)), ∀ n ∈ Finset.range (N + 1),
      ∀ k ∈ Finset.range (n + 1), bit w (i, k + 1, n) = a i (k + 1) n :=
    (eventually_all_finset _).mpr fun n _ ↦
      (eventually_all_finset _).mpr fun k _ ↦ R.agrees a i _ _
  filter_upwards [hl, ht] with w hw ht'
  by_contra! he
  have h := Nat.find_spec (fails i x w)
  change Fail i x w (cutoff i x w) at h
  rcases h with h | ⟨k, hk, h⟩
  · exact hw.not_ge (h.trans he)
  · rw [ht' _ (Finset.mem_range.mpr (Nat.lt_succ_of_le he))
      _ (Finset.mem_range.mpr (Nat.lt_succ_of_le hk)), ha] at h
    exact h rfl

private def Earlier (a : Ω I) (i j : I) (x y : A) :=
  ∀ᶠ w in (R.U a : Filter (D I)), cutoff i x w ≤ cutoff j y w

private theorem earlier_or (a : Ω I) (i j : I) (x y : A) :
    R.Earlier a i j x y ∨ R.Earlier a j i y x :=
  Ultrafilter.eventually_or.mp (Eventually.of_forall fun _ ↦ le_total _ _)

private def event (i j : I) (x : A) (k : ℕ) : Set (D I) :=
  {w | bit w (j, k + 1, cutoff i x w - 1) = true}

private def test (i : I) (x : A) (v : ℕ → Bool) : Set (D I) :=
  {w | v (cutoff i x w - 1) = true}

private theorem equal_test {a : Ω I} {i j : I} {x y : A}
    (ha : a i = pad x) (he : R.Earlier a i j x y) (k : ℕ) :
    event i j x k ∈ R.U a ↔ test i x (y k) ∈ R.U a := by
  classical
  apply eventually_congr
  filter_upwards [R.late ha k, he] with w hl hw
  have hn : cutoff i x w - 1 < cutoff j y w := by omega
  have hm : ¬ Fail j y w (cutoff i x w - 1) := Nat.find_min (fails j y w) hn
  have he' : bit w (j, k + 1, cutoff i x w - 1) = y k (cutoff i x w - 1) :=
    by_contra fun h ↦ hm (Or.inr ⟨k, by omega, h⟩)
  simp only [he']

private theorem flip_test {a : Ω I} {i : I} {x : A} (ha : a i = pad x)
    (z : Z) (t s : Fin 3) (k : ℕ) :
    ((test i x (arr z t k) ∈ R.U a ↔ test i x (arr z s k) ∈ R.U a) ↔
      (z.1 k).2 t = (z.1 k).2 s) := by
  by_cases he : (z.1 k).2 t = (z.1 k).2 s
  · have h : test i x (arr z t k) = test i x (arr z s k) := by
      ext w
      simp [test, arr, act, he]
    rw [h, he]
    simp
  have hh : test i x (arr z t k) ∈ R.U a ↔ (test i x (arr z s k))ᶜ ∈ R.U a := by
    apply eventually_congr
    filter_upwards [R.late ha (z.1 k).1] with w hw
    have hle : (z.1 k).1 ≤ cutoff i x w - 1 := by omega
    change arr z t k _ = true ↔ ¬ arr z s k _ = true
    cases h₁ : (z.1 k).2 t <;> cases h₂ : (z.1 k).2 s <;>
      simp_all [arr, act]
  rw [Ultrafilter.compl_mem_iff_notMem] at hh
  exact iff_of_false (by tauto) he

open Classical in
private noncomputable def pair (i j : I) (x y : A) : Ω I :=
  fun k ↦ if k = i then pad x else if k = j then pad y else default

private theorem pair_symm {i j : I} (hne : i ≠ j) (x y : A) :
    pair i j x y = pair j i y x := by
  classical
  ext k
  unfold pair
  split_ifs <;> grind

private theorem left (i j : I) (x y : A) : pair i j x y i = pad x := by simp [pair]

private theorem mpair (i j : I) (x : A) : Measurable (pair i j x) := by
  classical
  have hpad : Measurable pad := by
    apply Measurable.of_eval
    rintro (_ | k)
    · exact measurable_const
    · exact measurable_pi_apply k
  refine Measurable.of_eval fun k ↦ ?_
  unfold pair
  split_ifs <;> first | exact measurable_const | exact hpad

private def good (i j : I) (x : A) (z : Z) :=
  ∀ t s, t ≠ s → Clash (fun k ↦ pair i j x ⁻¹' (R.g (event i j x k)).val) z t s

private theorem generic (i j : I) (x : A) :
    ∀ᶠ z in residual Z, R.good i j x z :=
  clash_generic _ (fun k ↦ mpair i j x (R.g (event i j x k)).property)

private def first (i j : I) (x y : A) := R.Earlier (pair i j x y) i j x y

private theorem some_first {i j : I} (hne : i ≠ j) (x y : A) :
    R.first i j x y ∨ R.first j i y x := by
  unfold first
  rw [pair_symm hne x y]
  exact R.earlier_or _ _ _ _ _

private noncomputable def support (i : I) (x : A) (v : ℕ → Bool) :=
  (supp (R.g (test i x v))).choose

private theorem clash {i j : I} {x : A} {z : Z} (hg : R.good i j x z)
    (hs : ∀ s k, j ∉ R.support i x (arr z s k))
    {t s : Fin 3} (ht : R.first i j x (arr z t)) (hu : R.first i j x (arr z s)) : t = s := by
  classical
  by_contra hne
  obtain ⟨k, hk⟩ := hg t s hne
  apply hk
  change (event i j x k ∈ R.U (pair i j x (arr z t)) ↔
    event i j x k ∈ R.U (pair i j x (arr z s))) ↔ _
  rw [R.equal_test (left _ _ _ _) ht, R.equal_test (left _ _ _ _) hu]
  have he : test i x (arr z s k) ∈ R.U (pair i j x (arr z s)) ↔
      test i x (arr z s k) ∈ R.U (pair i j x (arr z t)) := by
    apply (supp (R.g (test i x (arr z s k)))).choose_spec.2
    intro l hl
    have h : l ≠ j := fun e ↦ hs s k (e ▸ hl)
    simp [pair, h]
  rw [he]
  exact R.flip_test (left _ _ _ _) _ _ _ _

end Rep

private theorem impossible_pair (R : Rep I) {i j : I} (hne : i ≠ j)
    {z w : Z} (hx : ∀ t, R.good i j (arr z t) w)
    (hy : ∀ s, R.good j i (arr w s) z)
    (hs : ∀ t s k, j ∉ R.support i (arr z t) (arr w s k))
    (ht : ∀ s t k, i ∉ R.support j (arr w s) (arr z t k)) : False := by
  let p (t s) := R.first i j (arr z t) (arr w s)
  have hp (t s u) : p t s → p t u → s = u := R.clash (hx t) (hs t)
  have hh (s) : p 0 s ∨ p 1 s := by
    rcases R.some_first hne (arr z 0) (arr w s) with h | h
    · exact Or.inl h
    rcases R.some_first hne (arr z 1) (arr w s) with h' | h'
    · exact Or.inr h'
    exact False.elim (zero_ne_one (R.clash (hy s) (ht s) h h'))
  have h01 := hp 0 0 1
  have h02 := hp 0 0 2
  have h12 := hp 0 1 2
  have h101 := hp 1 0 1
  have h102 := hp 1 0 2
  have h112 := hp 1 1 2
  have ha := hh 0
  have hb := hh 1
  have hc := hh 2
  grind

private theorem avoid {ι : Type} {κ : Cardinal.{0}} (hs : ℵ₀ ≤ κ)
    (hi : #ι ≤ κ) (hI : κ < #I) (F : ι → Set I) (hf : ∀ i, (F i).Countable) :
    ∃ i, ∀ j, i ∉ F j := by
  have hb : #(⋃ j, F j) ≤ κ :=
    (mk_iUnion_le F).trans ((mul_le_mul' hi
      (ciSup_le' fun j ↦ (mk_le_aleph0_iff.mpr (hf j)).trans hs)).trans
      (Cardinal.mul_eq_self hs).le)
  by_contra! hn
  rw [eq_univ_of_forall (fun i ↦ mem_iUnion.mpr (hn i)), mk_univ] at hb
  exact hI.not_ge hb

/-- Choose one triple simultaneously for all blocks and a small nonmeagre set of
candidate triples. Discard at most ℵ₂ blocks, then at most ℵ₁ in the reverse direction.
The surviving pair lets us choose the second triple from the nonmeagre set. -/
private theorem impossible (R : Rep I) (hi : #I = ℵ_ 3)
    (hn : meagreUniformityNumber = ℵ₁) (hc : ℵ_ 3 < meagreCoveringNumber) : False := by
  classical
  let J := (ℵ_ 2 : Cardinal.{0}).out
  have hj : #J = ℵ_ 2 := mk_out _
  have h₁ : ℵ₁ < #J := by rw [hj, aleph_lt_aleph]; norm_num
  have h₂ : #J < #I := by rw [hi, hj, aleph_lt_aleph]; exact_mod_cast (show (2 : ℕ) < 3 by decide)
  obtain ⟨e⟩ := h₂.le
  have hJ : ℵ₀ ≤ #J := aleph0_lt_aleph_one.le.trans h₁.le
  have hI := hJ.trans h₂.le
  obtain ⟨S, hs, hm⟩ := small hn
  have hS : #(S × Fin 3) ≤ ℵ₁ :=
    prod_bound (aleph0_le_aleph 1) hs (mk_le_aleph0.trans (aleph0_le_aleph 1))
  have hP : #(S × Fin 3 × Fin 3 × ℕ) ≤ ℵ₁ :=
    prod_bound (aleph0_le_aleph 1) hs (mk_le_aleph0.trans (aleph0_le_aleph 1))
  have hB : #(I × J × S × Fin 3) < meagreCoveringNumber :=
    (prod_bound hI le_rfl (prod_bound hI h₂.le
      ((hS.trans h₁.le).trans h₂.le))).trans_lt (hi.trans_lt hc)
  obtain ⟨z, hz⟩ := common hB
    (P := fun p z ↦ R.good (e p.2.1) p.1 (arr p.2.2.1.val p.2.2.2) z)
    fun p ↦ R.generic _ _ _
  let F (p : J × S × Fin 3 × Fin 3 × ℕ) :=
    insert (e p.1) (R.support (e p.1) (arr p.2.1.val p.2.2.1) (arr z p.2.2.2.1 p.2.2.2.2))
  obtain ⟨i, hi'⟩ := avoid hJ (prod_bound hJ le_rfl (hP.trans h₁.le)) h₂ F
    fun p ↦ (supp _).choose_spec.1.insert _
  let G (p : S × Fin 3 × Fin 3 × ℕ) :=
    e ⁻¹' R.support i (arr z p.2.1) (arr p.1.val p.2.2.1 p.2.2.2)
  obtain ⟨j, hj'⟩ := avoid (aleph0_le_aleph 1) hP h₁ G
    fun p ↦ (supp _).choose_spec.1.preimage e.injective
  have hg : ∀ᶠ w in residual Z, ∀ t, R.good i (e j) (arr z t) w :=
    eventually_all.mpr fun t ↦ R.generic _ _ _
  apply hm
  filter_upwards [hg] with w hw hws
  have hne : i ≠ e j := fun he ↦ hi' (j, ⟨w, hws⟩, 0, 0, 0) (Or.inl he)
  exact impossible_pair R hne hw (fun s ↦ hz (i, j, ⟨w, hws⟩, s))
    (fun t s k ↦ hj' (⟨w, hws⟩, t, s, k))
    (fun s t k h ↦ hi' (j, ⟨w, hws⟩, s, t, k) (Or.inr h))

private theorem size (hi : #I = ℵ_ 3) (hc : ℵ_ 3 < meagreCoveringNumber) :
    #(Baire I) = 𝔠 := by
  have ha : #A = 𝔠 := by simp [A]
  refine le_antisymm ?_ ?_
  · have h := MeasurableSpace.cardinal_measurableSet_le_continuum
      (s := countableBasis A)
      ((mk_le_aleph0_iff.mpr (countable_countableBasis A)).trans aleph0_le_continuum)
    rw [← (isBasis_countableBasis A).borel_eq_generateFrom,
      ← BorelSpace.measurable_eq (α := A)] at h
    let V := {s : Set A // MeasurableSet s}
    let f (p : I × V) := (fun a : Ω I ↦ a p.1) ⁻¹' p.2.val
    change #{s : Set (Ω I) // @MeasurableSet (Ω I) MeasurableSpace.pi s} ≤ 𝔠
    rw [MeasurableSpace.pi_eq_generateFrom_projections]
    apply MeasurableSpace.cardinal_measurableSet_le_continuum
    refine (mk_le_mk_of_subset (t := range f) ?_).trans (mk_range_le.trans
      (prod_bound aleph0_le_continuum
        (hi.le.trans (hc.le.trans meagreCoveringNumber_le_continuum)) h))
    rintro _ ⟨i, t, ht, rfl⟩
    exact ⟨(i, ⟨t, ht⟩), rfl⟩
  · have hne : Nonempty I := mk_ne_zero_iff.mp (hi.trans_ne (aleph_pos _).ne')
    obtain ⟨i⟩ := hne
    rw [← ha]
    refine mk_le_of_injective (f := fun x : A ↦
      (⟨{a | a i = x}, (show Measurable (fun a : Ω I ↦ a i) by fun_prop)
        (measurableSet_singleton x)⟩ : Baire I)) ?_
    intro x y he
    have h : (fun _ : I ↦ x) ∈ {a : Ω I | a i = y} :=
      (congrArg Subtype.val he).subset (show (fun _ : I ↦ x) ∈ {a : Ω I | a i = x} from rfl)
    exact h

private abbrev Blocks := (ℵ_ 3 : Cardinal.{0}).out

/-- The category hypotheses satisfied after adding ℵ₄ Cohen reals. -/
@[expose] public def Hypothesis : Prop :=
  meagreUniformityNumber = ℵ₁ ∧ ℵ_ 3 < meagreCoveringNumber

private theorem obstruction (h : Hypothesis) : Obstruction (Baire Blocks) := by
  intro C c hh q hq
  let _ : SupSet C := ⟨fun S ↦ (hh S).choose⟩
  let l := completeLatticeOfSup C fun S ↦ (hh S).choose_spec
  let _ : CompleteBooleanAlgebra C := { c, l with }
  obtain ⟨g, hg⟩ := lifted q hq
  exact impossible ⟨g, hg⟩ (mk_out _) h.1 h.2

/-- In the indicated Cohen extension there is a compact basically disconnected space
which cannot embed in a Hausdorff extremally disconnected space. -/
public theorem disproved1691 (h : Hypothesis) :
    ¬ DowCompactBasicallyDisconnectedEmbedsEd :=
  negative_of_obstruction complete_baire (obstruction h)

/-- The counterexample has weight continuum, and even the remainder of ℕ
cannot contain a homeomorphic copy. -/
public theorem proved2555 (h : Hypothesis) :
    HartVanMillBasicallyDisconnectedWeightCNotInBetaNatRemainder :=
  positive_of_obstruction complete_baire (obstruction h) (size (mk_out _) h.2)

open Forcing Forcing.CantorTree Forcing.TreePoset Forcing.FormulaMeta

private def Covered (M : Set ZFSet.{0}) [TransitiveModel M] : Prop :=
  ∃ F ∈ M, HasInjectionIn M F (alephNatIn M 3) ∧
    (∀ T ∈ F, IsNowhereDenseTree T) ∧
    ∀ x ∈ cantorRealsIn M, ∃ T ∈ F, InTreeBody x T

private theorem formula : ∃ φ : ZFFormula, φ.IsSentence ∧
    ∀ M : Set ZFSet.{0}, ∀ [TransitiveModel M], (Satisfies M φ ↔ Covered M) := by
  have h3 : CaptureFormula.Term.{0} fun V _ _ ↦ alephNatIn V 3 :=
    term_cardSuccIn term_aleph2
  have hC : CaptureFormula.Term.{0} fun V _ _ ↦ cantorRealsIn V := by
    unfold cantorRealsIn
    uform_auto
  apply HasSentence.of_uniform
  unfold Covered IsNowhereDenseTree InTreeBody
  uform_auto [hC, h3]

private theorem faithful : Covered Set.univ ↔ meagreCoveringNumber ≤ ℵ_ 3 := by
  let C := ℕ → Bool
  let _ : PolishSpace C := {}
  have e : meagreCoveringNumberOf C = meagreCoveringNumber :=
    meagreCoveringNumberOf_eq_baire _ noIsolated
  have h : Covered Set.univ ↔
      ∃ G : Set (Set C), #G ≤ ℵ_ 3 ∧ (∀ B ∈ G, IsMeagre B) ∧ (Set.univ : Set C) ⊆ ⋃₀ G := by
    rw [← small_trees_iff (aleph0_le_aleph 3)]
    unfold Covered
    simp only [mem_univ, true_and, hasInjectionIn_univ_iff, card_alephNatIn_univ,
      cantor.all_iff, forall_const, Nat.cast_ofNat]
  rw [h]
  constructor
  · rintro ⟨G, hg, hm, hcov⟩
    rw [← e]
    have hle : meagreCoveringNumberOf C ≤ #G :=
      csInf_le' ⟨G, hm, univ_subset_iff.mp hcov, rfl⟩
    exact hle.trans hg
  intro he
  have hne :
      {κ | ∃ G : Set (Set C), (∀ B ∈ G, IsMeagre B) ∧ ⋃₀ G = Set.univ ∧ #G = κ}.Nonempty := by
    refine ⟨_, Set.range (fun x : C ↦ ({x} : Set C)), ?_, by ext; simp, rfl⟩
    rintro _ ⟨x, rfl⟩
    exact isMeagre_of_mk_lt_meagreUniformityNumber_polish noIsolated
      (mk_le_aleph0.trans_lt (aleph0_lt_aleph_one.trans_le aleph_one_le_meagreUniformityNumber))
  obtain ⟨G, hm, hcov, hg⟩ := csInf_mem hne
  exact ⟨G, (hg.trans e).le.trans he, hm, hcov.ge⟩

/-- An ℵ₃-indexed family of nowhere dense trees misses a fresh Cohen real. -/
private theorem no_cover (M : CTM.{0}) {κ : ZFSet.{0}}
    (hκM : κ ∈ M.carrier) (hκBig : ¬ HasInjectionIn M.carrier κ (aleph3In M.carrier))
    {G : Set ZFSet.{0}} (hG : IsGeneric (cohenPoset M.carrier κ hκM) G) :
    ¬ Covered (M.extend (cohenPoset M.carrier κ hκM) hG).carrier := by
  let poset := cohenPoset M.carrier κ hκM
  let MG := (M.extend poset hG).carrier
  have hccc := cohenPoset_hasCCC (M := M.carrier) hκM
  have h3Eq : aleph3In MG = aleph3In M.carrier := ccc_alephNatIn_eq M poset hccc hG 3
  rintro ⟨ℱ, hℱMG, hℱInj, hℱNwd, hℱCov⟩
  have hℱNe : ∃ T₀, T₀ ∈ ℱ := by
    have : TransitiveModel MG := (M.extend poset hG).model
    have hW : ZFSet.omega.{0} ∈ MG := TransitiveModel.omega_mem
    let z0 := ZFSet.prod ZFSet.omega.{0} {(∅ : ZFSet.{0})}
    have hz0In : z0 ∈ cantorRealsIn MG := mem_cantorRealsIn.mpr
      ⟨TransitiveModel.prod_mem hW (TransitiveModel.singleton_mem (TransitiveModel.empty_mem MG)),
       fun pr hpr => let ⟨n, hn, b, hb, hE⟩ := ZFSet.mem_prod.mp hpr
         hE ▸ ZFSet.pair_mem_prod.mpr ⟨hn, ZFSet.mem_singleton.mp hb ▸ zero_mem_two⟩,
       fun n hn => ⟨∅, ZFSet.pair_mem_prod.mpr ⟨hn, ZFSet.mem_singleton.mpr rfl⟩,
         fun b hb => ZFSet.mem_singleton.mp (ZFSet.pair_mem_prod.mp hb).2⟩⟩
    obtain ⟨T₀, hT₀, _⟩ := hℱCov z0 hz0In
    exact ⟨T₀, hT₀⟩
  obtain ⟨T₀, hT₀ℱ⟩ := hℱNe
  let Dom := ZFSet.prod (aleph3In M.carrier) rndBinSeqs.{0}
  obtain ⟨e, heMG, heFunc, heSurj, X, hXMG, hXMem⟩ :
      ∃ e ∈ MG, ZFSet.IsFunc (aleph3In M.carrier) ℱ e ∧
        (∀ T ∈ ℱ, ∃ α ∈ aleph3In M.carrier, ZFSet.pair α T ∈ e) ∧
      ∃ X ∈ MG, ∀ α ∈ aleph3In M.carrier, ∀ s ∈ rndBinSeqs.{0},
          ZFSet.pair α s ∈ X ↔ s ∈ apply e α := by
    have : TransitiveModel MG := (M.extend poset hG).model
    have h3MG : aleph3In M.carrier ∈ MG := h3Eq ▸ aleph3In_mem
    obtain ⟨e, heMG, heFunc, heSurj⟩ :=
      hasSurjectionIn_of_hasInjectionIn hℱMG h3MG hT₀ℱ (h3Eq ▸ hℱInj)
    let X := ZFSet.sep (fun pr => ∃ α ∈ aleph3In M.carrier, ∃ s ∈ rndBinSeqs.{0},
        pr = ZFSet.pair α s ∧ ∃ T ∈ ℱ, ZFSet.pair α T ∈ e ∧ s ∈ T) Dom
    have hXMG : X ∈ MG := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{0} =>
          ∃ α ∈ ρ 1, ∃ s ∈ ρ 2, ρ 0 = ZFSet.pair α s ∧ ∃ T ∈ ρ 3, ZFSet.pair α T ∈ ρ 4 ∧ s ∈ T) :=
        PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
          (PureDelta0.bex 5 ((PureDelta0.pair_mem 2 0 7).and (PureDelta0.mem 1 0)))))
      have hD1 := hRaw.toDefinable1 (M := MG) [aleph3In M.carrier, rndBinSeqs.{0}, ℱ, e]
        (by simp [MG, poset, h3MG, rndBinSeqs_mem, hℱMG, heMG])
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
          List.getD_cons_succ]) (TransitiveModel.prod_mem h3MG rndBinSeqs_mem)
    refine ⟨e, heMG, heFunc, heSurj, X, hXMG, fun α hα s hs => ?_⟩
    simp only [X, Dom, ZFSet.mem_sep, ZFSet.pair_mem_prod]
    constructor
    · rintro ⟨_, _, _, _, _, hp, T, _, hαT, hsT⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      exact (apply_eq_of_mem (isFunction_of_isFunc heFunc) hαT) ▸ hsT
    · intro hsT
      have hαT := pair_apply_mem (isFunction_of_isFunc heFunc) ((dom_eq_of_isFunc heFunc).symm ▸ hα)
      exact ⟨⟨hα, hs⟩, α, hα, s, hs, rfl, apply e α,
        (ZFSet.pair_mem_prod.mp (heFunc.1 hαT)).2, hαT, hsT⟩
  have hDomM : Dom ∈ M.carrier := by
    have : TransitiveModel M.carrier := M.model
    exact TransitiveModel.prod_mem aleph3In_mem rndBinSeqs_mem
  obtain ⟨τ, hτM, hτName, hXeq⟩ := hXMG
  obtain ⟨Φ, hΦFuns, _, hΦIff⟩ := ccc_nice_antichain_map M poset hDomM hτM hτName
  -- Find a fresh coordinate `ξ₀ ∈ κ` outside the `≤ ℵ₃` coordinate support of `Φ`.
  obtain ⟨ξ₀, hξ₀κ, hξ₀Fresh⟩ : ∃ ξ₀ ∈ κ, ∀ u ∈ Dom, ∀ p ∈ apply Φ u,
      ∀ m ∈ ZFSet.omega.{0}, ∀ b ∈ zfNat.{0} 2, ZFSet.pair (ZFSet.pair ξ₀ m) b ∉ p := by
    have : TransitiveModel M.carrier := M.model
    have hW : ZFSet.omega.{0} ∈ M.carrier := TransitiveModel.omega_mem
    have hω3M : aleph3In M.carrier ∈ M.carrier := aleph3In_mem
    have hDomInj3 : HasInjectionIn M.carrier Dom (aleph3In M.carrier) :=
      hasInjectionIn_trans hDomM (TransitiveModel.prod_mem hω3M hω3M) hω3M
        (hasInjectionIn_prod_map hω3M rndBinSeqs_mem hω3M hω3M
          (hasInjectionIn_of_subset hω3M fun _ h => h)
          (hasInjectionIn_trans rndBinSeqs_mem hW hω3M isCountableIn_rndBinSeqs
            (hasInjectionIn_of_subset hW (omega_subset_alephNatIn 3))))
        (hasInjectionIn_card_prod_self hω3M isCardinalIn_aleph3In (omega_subset_alephNatIn 3))
    obtain ⟨hIM, hIInj3⟩ := cohenPoset_support_card_le hκM hDomM hω3M isOrdinal_aleph3In
      (omega_subset_alephNatIn 3) hDomInj3 hΦFuns
    have hEx : ∃ ξ₀ ∈ κ, ξ₀ ∉ ZFSet.sep (fun ξ => ∃ u ∈ Dom, ∃ p ∈ apply Φ u,
        ∃ m ∈ ZFSet.omega.{0}, ∃ b ∈ zfNat.{0} 2, ZFSet.pair (ZFSet.pair ξ m) b ∈ p) κ := by
      by_contra hAll; push Not at hAll
      exact hκBig (hasInjectionIn_trans hκM hIM hω3M (hasInjectionIn_of_subset hκM hAll) hIInj3)
    obtain ⟨ξ₀, hξ₀κ, hξ₀Not⟩ := hEx
    exact ⟨ξ₀, hξ₀κ, fun u hu p hp m hm b hb hmem =>
      hξ₀Not (ZFSet.mem_sep.mpr ⟨hξ₀κ, u, hu, p, hp, m, hm, b, hb, hmem⟩)⟩
  -- `cohenReal M hκM G ξ₀` must lie in `[T]` for some `T = e(α) ∈ ℱ`.
  obtain ⟨T, hTℱ, hxInT⟩ := hℱCov (cohenReal M hκM G ξ₀)
    (cohenReal_mem_cantorRealsIn M hκM hξ₀κ hG).1
  obtain ⟨α, hα3, hαT⟩ := heSurj T hTℱ
  have hTeq : apply e α = T := apply_eq_of_mem (isFunction_of_isFunc heFunc) hαT
  -- Slice `Φ` at `α` to obtain `Φα : rndBinSeqs → antichainsIn M poset`.
  have : TransitiveModel M.carrier := M.model
  have hB : rndBinSeqs.{0} ∈ M.carrier := rndBinSeqs_mem
  have hαM : α ∈ M.carrier := TransitiveModel.trans aleph3In_mem hα3
  obtain ⟨hΦM, hΦFunc⟩ := (TransitiveModel.mem_funsIn hDomM (antichainsIn_mem poset)).mp hΦFuns
  let Φα := ZFSet.sep (fun pr => ∃ s ∈ rndBinSeqs.{0}, ∃ A ∈ antichainsIn M.carrier poset,
      pr = ZFSet.pair s A ∧ ZFSet.pair (ZFSet.pair α s) A ∈ Φ)
    (ZFSet.prod rndBinSeqs.{0} (antichainsIn M.carrier poset))
  have hΦαM : Φα ∈ M.carrier := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{0} =>
        ∃ s ∈ ρ 1, ∃ A ∈ ρ 2, ρ 0 = ZFSet.pair s A ∧ ZFSet.pair (ZFSet.pair (ρ 3) s) A ∈ ρ 4) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        (rnd_pureDelta0_pairPairMem 5 1 0 6)))
    have hD1 := hRaw.toDefinable1 (M := M.carrier)
      [rndBinSeqs.{0}, antichainsIn M.carrier poset, α, Φ]
      (by simp [hB, antichainsIn_mem poset, hαM, hΦM])
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
        List.getD_cons_succ]) (TransitiveModel.prod_mem hB (antichainsIn_mem poset))
  have hΦαFunc : ZFSet.IsFunc rndBinSeqs.{0} (antichainsIn M.carrier poset) Φα := by
    refine ⟨ZFSet.sep_subset, fun s hsB => ?_⟩
    obtain ⟨A, hαsA, hU⟩ := hΦFunc.2 (ZFSet.pair α s) (ZFSet.pair_mem_prod.mpr ⟨hα3, hsB⟩)
    have hAP := (ZFSet.pair_mem_prod.mp (hΦFunc.1 hαsA)).2
    refine ⟨A, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hsB, hAP⟩, s, hsB, A, hAP, rfl, hαsA⟩,
      fun A' hA' => ?_⟩
    obtain ⟨_, _, _, _, _, hp, hαsA'⟩ := ZFSet.mem_sep.mp hA'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    exact hU A' hαsA'
  have hΦαApp : ∀ s ∈ rndBinSeqs.{0}, apply Φα s = apply Φ (ZFSet.pair α s) := fun s hsB => by
    have hαsDom : ZFSet.pair α s ∈ Dom := ZFSet.pair_mem_prod.mpr ⟨hα3, hsB⟩
    have hαsA := pair_apply_mem (isFunction_of_isFunc hΦFunc)
      ((dom_eq_of_isFunc hΦFunc).symm ▸ hαsDom)
    have hAP := (ZFSet.pair_mem_prod.mp (hΦFunc.1 hαsA)).2
    exact apply_eq_of_mem (isFunction_of_isFunc hΦαFunc) (ZFSet.mem_sep.mpr
      ⟨ZFSet.pair_mem_prod.mpr ⟨hsB, hAP⟩, s, hsB, apply Φ (ZFSet.pair α s), hAP, rfl, hαsA⟩)
  exact cohenPoset_fresh_real_avoids_nwd_tree M hκM hξ₀κ hG
    ((TransitiveModel.mem_funsIn hB (antichainsIn_mem poset)).mpr ⟨hΦαM, hΦαFunc⟩)
    (fun s hsB => by
      rw [hΦαApp s hsB, ← hTeq, ← hXMem α hα3 s hsB, ← hXeq]
      exact hΦIff _ (ZFSet.pair_mem_prod.mpr ⟨hα3, hsB⟩) G hG)
    (fun s hsB u hu => hξ₀Fresh _ (ZFSet.pair_mem_prod.mpr ⟨hα3, hsB⟩) u (hΦαApp s hsB ▸ hu))
    (hℱNwd T hTℱ) hxInT

/-- Adding ℵ₄ Cohen reals makes the first ℵ₁ of them nonmeagre and leaves no cover
by ℵ₃ meagre sets. -/
public noncomputable def consistent : ConsistentWithZFC Hypothesis where
  sentence := meagreUniformityEqAleph1Sentence.and (.not formula.choose)
  isSentence := by
    change max meagreUniformityEqAleph1Sentence.freeBound formula.choose.freeBound = 0
    have h : meagreUniformityEqAleph1Sentence.freeBound = 0 :=
      meagreUniformityEqAleph1IndependentOfZFC.isSentence
    rw [h, formula.choose_spec.1, max_self]
  faithful := and_congr meagreUniformityEqAleph1IndependentOfZFC.faithful
    ((not_congr ((formula.choose_spec.2 Set.univ).trans faithful)).trans not_le)
  model := by
    obtain ⟨M, _⟩ := exists_ctm_ch_constructible.{0}
    let P := cohenPoset M.carrier (alephNatIn M.carrier 4) (alephNatIn_mem 4)
    obtain ⟨G, hG, _⟩ := exists_generic M P P.one_mem_P
    have hs : aleph1In M.carrier ⊆ alephNatIn M.carrier 4 :=
      (isOrdinal_alephNatIn 4).isTransitive _ (alephNatIn_mem_of_lt (show 1 < 4 by decide))
    exact ⟨M.extend P hG,
      satisfies_meagreUniformityEqAleph1Sentence_iff.mpr
        (cohenPoset_meagreUniformityEqAleph1In M (alephNatIn_mem 4) hs hG),
      fun h ↦ no_cover M (alephNatIn_mem 4) (not_hasInjectionIn_cardSuccIn (alephNatIn_mem 3))
        hG ((formula.choose_spec.2 (M.extend P hG).carrier).mp h)⟩
end TopologyByExample.OpenProblems.Resolved.TbeOp1691
