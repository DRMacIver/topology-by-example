/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ1
import TopologyByExample.OpenProblems.Resolved.NbhdExtensor
import TopologyByExample.OpenProblems.Resolved.SuspensionWeak
import Mathlib.Topology.MetricSpace.PiNat
import Mathlib.Topology.TietzeExtension
import Mathlib.Topology.ShrinkingLemma
import TopologyByExample.OpenProblems.Resolved.TbeOp4491
import TopologyByExample.OpenProblems.Resolved.TbeOp4609
import all TopologyByExample.OpenProblems.Resolved.EfdClass
import TopologyByExample.OpenProblems.Resolved.GeneralPosition
import TopologyByExample.OpenProblems.Resolved.Basic
import TopologyByExample.OpenProblems.Resolved.JoinRaise
import TopologyByExample.OpenProblems.Resolved.OrdinaryUnions
import TopologyByExample.OpenProblems.Resolved.TrLDim
import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# Weak infinite dimension and the extension preorder

For a compact ANR target a partial map on a normal space extends to the
closure of its domain in the Stone–Čech compactification. Enlarging the
original domains before restricting and shrinking the resulting finite cover
gives preservation of weak infinite dimensionality modulo this target.

Suppose the compact space is weakly infinite-dimensional modulo L. In a
sequence of M problems reserve the first, and choose scalar cutoffs for
the rest. Each problem has an extension off the set where its cutoff
equals a freely chosen continuous comparison function with values in (0, 1).

Group the cutoffs into countably many Hilbert cube coordinates. Each
resulting map to the cube gives one L problem by restricting to a copy of L.
Finitely many solutions give a closed cover. To solve an arbitrary L problem,
visit those cover elements in turn, choosing the corresponding comparisons
to encode its current values. Paste the solution on the part of the cover
element where all comparisons agree with their cutoffs. Each enlarged map
remains continuous because we chose the comparisons after the previous step.

Use fresh cutoffs at each stage to solve a countable list of L problems.
Their solutions, together with the reserved problem, determine a compact
metric image of the set of simultaneous coincidences. By choosing the tests
on successively longer initial segments of this product, L is an absolute
extensor for the image. The extension preorder gives a solution to the
reserved problem there. Pull back and take a finite subcover.

Downward closure of ordinary ANRs follows. Since each member of efd-C
lies below an ordinary polyhedron in the extension preorder, efd-C is
exactly the class of ordinary compact ANRs, hence closed under joins.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.TbeOp4603

open QagtPartQ1 OrdinaryPolyhedra

variable {X L : Type} [TopologicalSpace X] [TopologicalSpace L] [NormalSpace X]

private theorem lift (hL : IsANRCompact L) {F : Set X} (hF : IsClosed F)
    {f : X → L} (hf : ContinuousOn f F) :
    ∃ g : StoneCech X → L, ContinuousOn g (closure (stoneCechUnit '' F)) ∧
      ∀ x ∈ F, g (stoneCechUnit x) = f x := by
  classical
  have := hL.1
  have := hL.2.1
  have := hL.2.2.1
  let := metrizableSpaceMetric L
  obtain ⟨e, he⟩ := Metric.PiNatEmbed.exists_embedding_to_hilbert_cube (X := L)
  choose w hw hwe using fun n ↦ NbhdExtensor.exists_interval_extension hF
    ((continuous_apply n).comp_continuousOn (he.continuous.comp_continuousOn hf))
  let u : C(X, ℕ → unitInterval) := ⟨fun x n ↦ w n x, continuous_pi hw⟩
  let v := stoneCechExtend u.continuous
  have hv : Continuous v := continuous_stoneCechExtend _
  have heq : ∀ x ∈ F, v (stoneCechUnit x) = e (f x) := fun x hx ↦ by
    rw [show v (stoneCechUnit x) = u x from stoneCechExtend_stoneCechUnit _ _]
    exact funext fun n ↦ hwe n hx
  have hr : closure (stoneCechUnit '' F) ⊆ v ⁻¹' range e := by
    refine closure_minimal ?_ ((isCompact_range he.continuous).isClosed.preimage hv)
    rintro _ ⟨x, hx, rfl⟩
    exact ⟨f x, (heq x hx).symm⟩
  refine ⟨Function.invFun e ∘ v, ?_, fun x hx ↦ ?_⟩
  · rw [he.isInducing.continuousOn_iff]
    refine hv.continuousOn.congr fun x hx ↦ ?_
    exact Function.invFun_eq (hr hx)
  · rw [Function.comp_apply, heq x hx, Function.leftInverse_invFun he.injective]

private theorem enlarge (hL : IsANRCompact L) {F : Set (StoneCech X)} (hF : IsClosed F)
    {f : StoneCech X → L} (hf : ContinuousOn f F) :
    ∃ (D : Set X) (d : X → L), IsClosed D ∧ ContinuousOn d D ∧
      ∀ (W : Set X) (g : X → L), IsClosed W → D ⊆ W → ContinuousOn g W → EqOn g d D →
        ∃ (U : Set (StoneCech X)) (u : StoneCech X → L), IsOpen U ∧ F ⊆ U ∧
          ContinuousOn u U ∧ EqOn u f F ∧ closure (stoneCechUnit '' W) ⊆ U := by
  have := hL.2.2.1
  obtain ⟨V, v, hv, hfv, hv', hvf⟩ := exists_extension hL hF hf
  obtain ⟨P, hp, hfp, hpv⟩ := normal_exists_closure_subset hF hv hfv
  let D : Set X := stoneCechUnit ⁻¹' closure P
  have hpd : P ⊆ closure (stoneCechUnit '' D) := by
    refine (denseRange_stoneCechUnit.open_subset_closure_inter hp).trans (closure_mono ?_)
    rintro _ ⟨hx, x, rfl⟩
    exact ⟨x, subset_closure hx, rfl⟩
  refine ⟨D, v ∘ stoneCechUnit, isClosed_closure.preimage continuous_stoneCechUnit,
    hv'.comp continuous_stoneCechUnit.continuousOn (fun _ hx ↦ hpv hx),
    fun W g hw hd hg hgd ↦ ?_⟩
  obtain ⟨w, hw', hwg⟩ := lift hL hw hg
  have hwd : closure (stoneCechUnit '' D) ⊆ closure (stoneCechUnit '' W) :=
    closure_mono (image_mono hd)
  have hdv : closure (stoneCechUnit '' D) ⊆ V :=
    (closure_minimal (image_preimage_subset _ _) isClosed_closure).trans hpv
  have he : EqOn w v (stoneCechUnit '' D) := by
    rintro _ ⟨x, hx, rfl⟩
    exact (hwg _ (hd hx)).trans (hgd hx)
  have he' := he.of_subset_closure (hw'.mono hwd) (hv'.mono hdv) subset_closure Subset.rfl
  obtain ⟨U, u, hu, hwu, hu', huw⟩ := exists_extension hL isClosed_closure hw'
  have hfd := hfp.trans hpd
  exact ⟨U, u, hu, hfd.trans (hwd.trans hwu), hu', fun x hx ↦
    (huw (hwd (hfd hx))).trans ((he' (hfd hx)).trans (hvf hx)), hwu⟩

/-- Taking the Stone–Čech compactification preserves and reflects weak infinite
dimensionality modulo any compact ANR. -/
public theorem stoneCech_iff [T1Space X] (hL : IsANRCompact L) :
    IsLWid L (StoneCech X) ↔ IsLWid L X := by
  have := hL.1
  rw [isLWid_iff, isLWid_iff]
  constructor
  · rintro ⟨_, _, h⟩
    refine ⟨inferInstance, inferInstance, fun F f hf ↦ ?_⟩
    choose g hg hgf using fun n ↦ lift hL (hf n).1 (hf n).2
    obtain ⟨k, idx, hi, U, u, hu, hc⟩ := h (fun n ↦ closure (stoneCechUnit '' F n))
      g fun n ↦ ⟨isClosed_closure, hg n⟩
    have hs : ∀ n, F n ⊆ stoneCechUnit ⁻¹' closure (stoneCechUnit '' F n) :=
      fun _ x hx ↦ subset_closure ⟨x, hx, rfl⟩
    refine ⟨k, idx, hi, fun i ↦ stoneCechUnit ⁻¹' U i, fun i ↦ u i ∘ stoneCechUnit,
      fun i ↦ ⟨(hu i).1.preimage continuous_stoneCechUnit, (hs _).trans
        (preimage_mono (hu i).2.1), (hu i).2.2.1.comp continuous_stoneCechUnit.continuousOn
          (fun _ hx ↦ hx), fun x hx ↦ ?_⟩, ?_⟩
    · exact ((hu i).2.2.2 (hs _ hx)).trans (hgf _ _ hx)
    · rw [← preimage_iUnion, hc, preimage_univ]
  · rintro ⟨_, _, h⟩
    refine ⟨inferInstance, inferInstance, fun F f hf ↦ ?_⟩
    choose D d hd hd' he using fun n ↦ enlarge hL (hf n).1 (hf n).2
    obtain ⟨k, idx, hi, V, v, hv, hc⟩ := h D d fun n ↦ ⟨hd n, hd' n⟩
    obtain ⟨W, hwc, hw, hwv⟩ := exists_iUnion_eq_closed_subset
      (fun i ↦ (hv i).1) (fun _ ↦ toFinite _) hc
    choose U u hu hfu hu' huf hwu using fun i ↦ he (idx i) (D (idx i) ∪ W i) (v i)
      ((hd _).union (hw i)) subset_union_left
      ((hv i).2.2.1.mono (union_subset (hv i).2.1 (hwv i))) (hv i).2.2.2
    have hsub : range (stoneCechUnit : X → StoneCech X) ⊆
        ⋃ i, closure (stoneCechUnit '' (D (idx i) ∪ W i)) := by
      rintro _ ⟨x, rfl⟩
      obtain ⟨i, hx⟩ := mem_iUnion.1 (hwc.symm.subset (mem_univ x))
      exact mem_iUnion.2 ⟨i, subset_closure ⟨x, Or.inr hx, rfl⟩⟩
    refine ⟨k, idx, hi, U, u, fun i ↦ ⟨hu i, hfu i, hu' i, huf i⟩, ?_⟩
    exact univ_subset_iff.1 (denseRange_stoneCechUnit.closure_range.symm.subset.trans
      ((closure_minimal hsub (isClosed_iUnion_of_finite fun _ ↦ isClosed_closure)).trans
        (iUnion_mono hwu)))

/-- The extension preorder question can be tested just on compact Hausdorff spaces. -/
public theorem compact_iff : FedorchukExtPreorderImpliesWidInclusion ↔
    ∀ (L M X : Type) [TopologicalSpace L] [TopologicalSpace M] [TopologicalSpace X],
      IsANRCompact L → IsANRCompact M → ExtLe L M → CompactSpace X → T2Space X →
        IsLWid L X → IsLWid M X := by
  refine ⟨fun h L M X _ _ _ hl hm he _ _ ↦ h L M X hl hm he, ?_⟩
  intro h L M X _ _ _ hl hm he hx
  have := hx.1
  have := hx.2.1
  exact (stoneCech_iff hm).1 (h L M (StoneCech X) hl hm he inferInstance inferInstance
    ((stoneCech_iff hl).2 hx))

private abbrev Cube := ℕ → unitInterval
private abbrev Box := ℕ → Cube

private noncomputable def inner (t : unitInterval) : unitInterval :=
  ⟨(t.val + 1) / 3, by
    obtain ⟨ha, hb⟩ := t.property
    constructor <;> linarith⟩

private theorem inner_cont : Continuous inner := by unfold inner; fun_prop

private theorem inner_inj : Function.Injective inner := by
  intro x y h
  have he : (x.val + 1) / 3 = (y.val + 1) / 3 := congrArg Subtype.val h
  exact Subtype.ext (by linarith)

private noncomputable def scale (y : Cube) : Cube := inner ∘ y

private theorem scale_cont : Continuous scale :=
  continuous_pi fun i ↦ inner_cont.comp (continuous_apply i)

private theorem scale_inj : Function.Injective scale :=
  fun _ _ h ↦ funext fun i ↦ inner_inj (congrFun h i)

private theorem code {F : Set X} {f : X → L} {e : L → Cube}
    (he : Continuous e) (hF : IsClosed F) (hf : ContinuousOn f F) :
    ∃ w : C(X, Cube), ∀ x ∈ F, w x = e (f x) := by
  choose w hw hwe using fun n ↦ NbhdExtensor.exists_interval_extension hF
    ((continuous_apply n).comp_continuousOn (he.comp_continuousOn hf))
  exact ⟨⟨fun x n ↦ w n x, continuous_pi hw⟩, fun x hx ↦ funext fun n ↦ hwe n hx⟩

private theorem inv_cont {e : L → Cube} [Nonempty L] (he : IsEmbedding e) :
    ContinuousOn (Function.invFun e) (range e) := by
  rw [he.isInducing.continuousOn_iff]
  exact continuousOn_id.congr fun _ hx ↦ Function.invFun_eq hx

/-- One partial map can be extended to all simultaneous coincidence points. -/
private theorem solve [CompactSpace L] [Nonempty L] {e : L → Cube} (he : IsEmbedding e)
    (hw : IsLWid L X) (r : ℕ → C(X, Cube))
    {F : Set X} {f : X → L} (hF : IsClosed F) (hf : ContinuousOn f F) :
    ∃ (w : C(X, Cube)) (v : ℕ → C(X, Cube)), (∀ x ∈ F, w x = e (f x)) ∧
      ∀ x, (∀ j, r j x = scale (v j x)) → w x ∈ range e := by
  classical
  let a := scale ∘ e
  have ha : IsEmbedding a :=
    ((scale_cont.comp he.continuous).isClosedEmbedding (scale_inj.comp he.injective)).isEmbedding
  let D := fun n ↦ r n ⁻¹' range a
  let p := fun n ↦ Function.invFun a ∘ r n
  obtain ⟨k, idx, hi, U, g, hg, hc⟩ := (isLWid_iff.1 hw).2.2 D p fun n ↦
    ⟨(isCompact_range ha.continuous).isClosed.preimage (r n).continuous,
      (inv_cont ha).comp (r n).continuous.continuousOn fun _ hx ↦ hx⟩
  obtain ⟨B, hcov, hB, hBU⟩ := exists_iUnion_eq_closed_subset
    (fun i ↦ (hg i).1) (fun _ ↦ toFinite _) hc
  have step : ∀ s : Set (Fin k), s.Finite →
      ∃ (A : Set X) (b : X → L) (v : Fin k → C(X, Cube)),
        IsClosed A ∧ F ⊆ A ∧ ContinuousOn b A ∧ EqOn b f F ∧
        ∀ i ∈ s, ∀ x ∈ B i, r (idx i) x = scale (v i x) → x ∈ A := by
    intro s hs
    induction s, hs using Set.Finite.induction_on with
    | empty => exact ⟨F, f, fun _ ↦ 0, hF, Subset.rfl, hf, fun _ _ ↦ rfl,
        fun _ h ↦ (notMem_empty _ h).elim⟩
    | @insert i s his _ ih =>
      obtain ⟨A, b, v, hA, hFA, hb, hbf, hv⟩ := ih
      obtain ⟨w, hw⟩ := code he.continuous hA hb
      let C := B i ∩ {x | r (idx i) x = scale (w x)}
      have hC : IsClosed C := (hB i).inter
        (isClosed_eq (r _).continuous (scale_cont.comp w.continuous))
      let c := fun x ↦ if x ∈ A then b x else g i x
      have hcb : EqOn c b A := fun _ hx ↦ ite_eq_left hx
      have hcg : EqOn c (g i) C := by
        intro x hx
        by_cases hxA : x ∈ A
        · have heq : r (idx i) x = a (b x) :=
            hx.2.trans (congrArg scale (hw x hxA))
          rw [hcb hxA, (hg i).2.2.2 (show x ∈ D (idx i) from ⟨_, heq.symm⟩)]
          simp only [p, Function.comp_apply, heq]
          exact (Function.leftInverse_invFun ha.injective _).symm
        exact ite_eq_right hxA
      refine ⟨A ∪ C, c, Function.update v i w, hA.union hC, hFA.trans subset_union_left,
        (hb.congr hcb).union_of_isClosed
          (((hg i).2.2.1.mono (inter_subset_left.trans (hBU i))).congr hcg) hA hC,
        fun x hx ↦ (hcb (hFA hx)).trans (hbf hx), ?_⟩
      rintro j (rfl | hj) x hx heq
      · exact Or.inr ⟨hx, by simpa using heq⟩
      · rw [Function.update_of_ne (show j ≠ i from fun h ↦ his (h ▸ hj))] at heq
        exact Or.inl (hv j hj x hx heq)
  obtain ⟨A, b, v, hA, hFA, hb, hbf, hv⟩ := step univ (toFinite _)
  obtain ⟨w, hw⟩ := code he.continuous hA hb
  refine ⟨w, Function.extend idx v (fun _ ↦ 0), fun x hx ↦ (hw x (hFA hx)).trans
    (congrArg e (hbf hx)), fun x hr ↦ ?_⟩
  obtain ⟨i, hx⟩ := mem_iUnion.1 (hcov.symm.subset (mem_univ x))
  exact ⟨b x, (hw x (hv i (mem_univ i) x hx (by rw [hr, hi.extend_apply]))).symm⟩

open NbhdExtensor

/-- A finite initial segment controls a partial map on a compact set. -/
private theorem prefix_bound {K : Type} [MetricSpace K] {D V : Set Box} {p : Box → K}
    (hD : IsClosed D) (hV : IsOpen V) (hDV : D ⊆ V) (hp : ContinuousOn p V)
    {ε : ℝ} (hε : 0 < ε) :
    ∃ n : ℕ, ∀ x ∈ D, ∀ y : Box, (∀ i < n, x i = y i) → y ∈ V ∧ dist (p x) (p y) < ε := by
  let G : Set (Box × Box) := (V ×ˢ V) ∩ {z | dist (p z.1) (p z.2) < ε}
  have ho : IsOpen G := by
    have hc : ContinuousOn (fun z : Box × Box ↦ dist (p z.1) (p z.2)) (V ×ˢ V) :=
      continuous_dist.comp_continuousOn
        ((hp.comp (s := V ×ˢ V) continuous_fst.continuousOn (fun _ hz ↦ hz.1)).prodMk
          (hp.comp (s := V ×ˢ V) continuous_snd.continuousOn (fun _ hz ↦ hz.2)))
    exact hc.isOpen_inter_preimage (hV.prod hV) isOpen_Iio
  let U := fun i : ℕ ↦ {z : Box × Box | z.1 i ≠ z.2 i}
  have hU : ∀ i, IsOpen (U i) := fun i ↦ isOpen_ne_fun
    ((continuous_apply i).comp continuous_fst) ((continuous_apply i).comp continuous_snd)
  obtain ⟨t, ht⟩ := ((hD.preimage (continuous_fst (Y := Box))).sdiff ho).isCompact
    |>.elim_finite_subcover
    U hU (by
      rintro ⟨x, y⟩ ⟨hx, hn⟩
      by_contra h
      have he : x = y := funext fun i ↦ by_contra fun h' ↦ h (mem_iUnion.2 ⟨i, h'⟩)
      subst y
      exact hn ⟨⟨hDV hx, hDV hx⟩, by simpa using hε⟩)
  refine ⟨t.sup id + 1, fun x hx y he ↦ ?_⟩
  have hg : (x, y) ∈ G := by
    by_contra h
    obtain ⟨i, hi, hu⟩ := mem_iUnion₂.1 (ht (show (x, y) ∈ Prod.fst ⁻¹' D \ G from ⟨hx, h⟩))
    exact hu (he i (Nat.lt_succ_of_le (Finset.le_sup (f := id) hi)))
  exact ⟨hg.1.2, hg.2⟩

private theorem tests {K : Type} [TopologicalSpace K] [Nonempty K]
    [MetrizableSpace K] [CompactSpace K] (hK : NbhdExt K) :
    ∃ (C : ℕ → Set Box) (p : ℕ → Box → K),
      (∀ n, IsClosed (C n) ∧ ContinuousOn (p n) (C n)) ∧
      ∀ Y : Set Box, IsClosed Y →
        (∀ n, ∃ g : Box → K, ContinuousOn g Y ∧
          ∀ x ∈ Y, ∃ z : Box, (∀ i ≤ n, z i = x i) ∧ (z ∈ C n → g x = p n z)) →
        IsAbsExtensor Y K := by
  classical
  let _ : MetricSpace K := metrizableSpaceMetric K
  obtain ⟨δ, hδ, hc⟩ := exists_extension_of_close hK
  obtain ⟨D, V, ψ, hD, hV, hDV, hψ, ht⟩ := exists_countable_family hK Box
  choose U hU hDU hUV using fun i ↦ normal_exists_closure_subset (hD i) (hV i) (hDV i)
  choose N hN using fun i ↦ prefix_bound (hD i) (hU i) (hDU i)
    ((hψ i).mono (subset_closure.trans (hUV i))) (half_pos hδ)
  refine ⟨fun n ↦ closure (U n.unpair.1), fun n ↦ ψ n.unpair.1,
    fun n ↦ ⟨isClosed_closure, (hψ _).mono (hUV _)⟩, fun Y hY hs F hF f hf ↦ ?_⟩
  let A := Subtype.val '' F
  have hA := hY.isClosedEmbedding_subtypeVal.isClosedMap F hF
  let a : Box → K := Function.extend (fun x : F ↦ x.val.val) f (fun _ ↦ Classical.arbitrary K)
  have ha : ∀ x : F, a x.val.val = f x :=
    (Subtype.val_injective.comp Subtype.val_injective).extend_apply _ _
  have ha' : ContinuousOn a A := by
    rw [show A = Subtype.val '' F from rfl, IsInducing.subtypeVal.continuousOn_image_iff,
      continuousOn_iff_continuous_domRestrict]
    exact hf.congr fun x ↦ (ha x).symm
  obtain ⟨i, hi, hd⟩ := ht A a hA ha' _ (half_pos hδ)
  let n := Nat.pair i (N i)
  obtain ⟨g, hg, he⟩ := hs n
  obtain ⟨b, hb, hbf⟩ := hc Y F (fun x ↦ a x.val) (fun x ↦ g x.val) hF
    (ha'.comp continuous_subtypeVal.continuousOn fun x hx ↦ ⟨x, hx, rfl⟩)
    (hg.comp_continuous continuous_subtypeVal fun x ↦ x.property) (by
      intro x hx
      have hxa : x.val ∈ A := ⟨x, hx, rfl⟩
      obtain ⟨z, hz, heq⟩ := he x.val x.property
      obtain ⟨hu, hd'⟩ := hN i x.val (hi hxa) z fun j hj ↦
        (hz j (hj.le.trans (Nat.right_le_pair _ _))).symm
      simp only [n, Nat.unpair_pair] at heq
      rw [heq (subset_closure hu)]
      exact (dist_triangle _ (ψ i x.val) _).trans_lt
        ((add_lt_add (hd _ hxa) hd').trans_eq (add_halves δ)))
  exact ⟨b, hb, fun x ↦ (hbf x.property).trans (ha x)⟩

/-- Construct a compact metric image of the remaining coincidence set on which
all partial maps to the smaller target extend. -/
private theorem factor [CompactSpace X]
    (hL : IsANRCompact L) (hw : IsLWid L X)
    (b : C(X, Cube)) (r : ℕ → ℕ → C(X, Cube)) :
    ∃ (v : ℕ → ℕ → C(X, Cube)) (q : C(X, Box)) (Y : Set Box),
      IsClosed Y ∧ IsAbsExtensor Y L ∧ (∀ x, q x 0 = b x) ∧
      ∀ x, (∀ n j, r n j x = scale (v n j x)) → q x ∈ Y := by
  classical
  have := hL.1
  have := hL.2.1
  have := hL.2.2.1
  let := metrizableSpaceMetric L
  obtain ⟨e, he⟩ := Metric.PiNatEmbed.exists_embedding_to_hilbert_cube (X := L)
  obtain ⟨D, p, hd, ht⟩ := tests (nbhdExt_of_isANRCompact hL)
  choose w v hwf hv using fun n (a : C(X, Box)) ↦
    solve he hw (r n) ((hd n).1.preimage a.continuous)
      ((hd n).2.comp a.continuous.continuousOn (fun _ hx ↦ hx))
  let initial (n : ℕ) (s : ∀ m, m < n → C(X, Cube)) : C(X, Box) :=
    ⟨fun x i ↦ Nat.casesOn i (b x) fun m ↦ if h : m < n then s m h x else 0, by
      apply continuous_pi
      rintro (_ | i)
      · exact b.continuous
      · simp only
        split
        · exact (s _ _).continuous
        · exact continuous_const⟩
  let step := fun n (s : ∀ m, m < n → C(X, Cube)) ↦ w n (initial n s)
  let u : ℕ → C(X, Cube) :=
    fun n ↦ Nat.strongRecOn (motive := fun _ ↦ C(X, Cube)) n step
  let a := fun n ↦ initial n fun m _ ↦ u m
  have hu : ∀ n, u n = w n (a n) := fun n ↦ Nat.strongRecOn_eq step n
  let v' := fun n ↦ v n (a n)
  let q : C(X, Box) := ⟨fun x i ↦ Nat.casesOn i (b x) fun m ↦ u m x, by
    apply continuous_pi
    rintro (_ | m)
    · exact b.continuous
    · exact (u m).continuous⟩
  have ha : ∀ x n i, i ≤ n → a n x i = q x i := by
    rintro x n (_ | i) hi
    · rfl
    · exact dite_eq_left (Nat.lt_of_succ_le hi)
  let S := {x | ∀ n j, r n j x = scale (v' n j x)}
  have hS : IsClosed S := by
    simp only [S, ofPred_forall]
    exact isClosed_iInter fun n ↦ isClosed_iInter fun j ↦
      isClosed_eq (r n j).continuous (scale_cont.comp (v' n j).continuous)
  have hY := (hS.isCompact.image q.continuous).isClosed
  refine ⟨v', q, q '' S, hY, ht _ hY ?_, fun _ ↦ rfl, fun x hx ↦ ⟨x, hx, rfl⟩⟩
  intro n
  refine ⟨fun y ↦ Function.invFun e (y (n + 1)),
    (inv_cont he).comp (continuous_apply _).continuousOn ?_, ?_⟩
  · rintro _ ⟨x, hx, rfl⟩
    change u n x ∈ range e
    rw [hu]
    exact hv n (a n) x (hx n)
  · rintro _ ⟨x, hx, rfl⟩
    refine ⟨a n x, ha x n, fun hd' ↦ ?_⟩
    change Function.invFun e (u n x) = _
    rw [hu, hwf n (a n) x hd']
    exact Function.leftInverse_invFun he.injective _

private theorem recover {M : Type} [TopologicalSpace M] (hM : IsANRCompact M)
    {e : M → Cube} (he : IsEmbedding e)
    {q : C(X, Box)} {Y : Set Box} (hY : IsClosed Y) (h : IsAbsExtensor Y M)
    {F : Set X} {f : X → M} (hF : IsClosed F) (hf : ContinuousOn f F)
    (hq : ∀ x ∈ F, q x 0 = e (f x)) :
    ∃ (U : Set X) (g : X → M), IsOpen U ∧ F ⊆ U ∧ ContinuousOn g U ∧ EqOn g f F ∧
      q ⁻¹' Y ⊆ U := by
  classical
  have := hM.1
  have := hM.2.1
  let b := fun y : Y ↦ y.val 0
  have hb : Continuous b := (continuous_apply _).comp continuous_subtypeVal
  have ha := (isCompact_range he.continuous).isClosed.preimage hb
  obtain ⟨u, hu, hu'⟩ := h _ ha _
    ((inv_cont he).comp hb.continuousOn (fun _ hx ↦ hx)).domRestrict
  let A := q ⁻¹' Y
  let c := fun x ↦ if hx : x ∈ A then u ⟨q x, hx⟩ else f x
  have hc : ContinuousOn c A := by
    rw [continuousOn_iff_continuous_domRestrict]
    exact (hu.comp ((q.continuous.comp continuous_subtypeVal).subtype_mk
      (fun x : A ↦ x.property))).congr fun x ↦ by simp [c]
  have hcf : EqOn c f F := by
    intro x hx
    by_cases hy : x ∈ A
    · have hmem : (⟨q x, hy⟩ : Y) ∈ b ⁻¹' range e := ⟨_, (hq x hx).symm⟩
      refine (dite_eq_left hy).trans ((hu' ⟨_, hmem⟩).trans ?_)
      change Function.invFun e (q x 0) = f x
      rw [hq x hx]
      exact Function.leftInverse_invFun he.injective _
    exact dite_eq_right hy
  have hA : IsClosed A := hY.preimage q.continuous
  obtain ⟨U, g, ho, hs, hg, heq⟩ := exists_extension hM (hA.union hF)
    (hc.union_of_isClosed (hf.congr hcf) hA hF)
  exact ⟨U, g, ho, subset_union_right.trans hs, hg,
    fun x hx ↦ (heq (Or.inr hx)).trans (hcf hx), subset_union_left.trans hs⟩

private theorem cutoff {M : Type} [TopologicalSpace M] (hM : IsANRCompact M)
    {F : Set X} {f : X → M} (hF : IsClosed F) (hf : ContinuousOn f F) :
    ∃ r : C(X, unitInterval), ∀ v : C(X, unitInterval),
      ∃ (U : Set X) (g : X → M), IsOpen U ∧ F ⊆ U ∧ ContinuousOn g U ∧ EqOn g f F ∧
        ∀ x ∉ U, r x = inner (v x) := by
  classical
  have := hM.1
  obtain ⟨N, b, ho, hs, hb, hbf⟩ := exists_extension hM hF hf
  obtain ⟨r, h0, h1, hr⟩ := exists_continuous_zero_one_of_isClosed hF ho.isClosed_compl
    (disjoint_left.2 fun _ hx hn ↦ hn (hs hx))
  refine ⟨⟨fun x ↦ ⟨r x, hr x⟩, r.continuous.subtype_mk _⟩, fun v ↦ ?_⟩
  let z : X → ℝ := fun x ↦ (inner (v x)).val
  have hz : Continuous z := continuous_subtypeVal.comp (inner_cont.comp v.continuous)
  have hv : ∀ x, 0 < z x ∧ z x < 1 := by
    intro x
    change 0 < ((v x).val + 1) / 3 ∧ ((v x).val + 1) / 3 < 1
    obtain ⟨h, h'⟩ := (v x).property
    constructor <;> linarith
  let g := fun x ↦ if r x < z x then b x else Classical.arbitrary M
  have hg : ContinuousOn g {x | r x < z x} :=
    (hb.mono (fun x hx ↦ by_contra fun h ↦ (not_lt_of_ge (hv x).2.le)
      ((show r x = 1 from h1 h).symm.trans_lt hx))).congr (fun _ hx ↦ ite_eq_left hx)
  have hg' : ContinuousOn g {x | z x < r x} :=
    continuousOn_const.congr fun _ hx ↦ ite_eq_right (not_lt_of_ge (le_of_lt hx))
  have hF' : F ⊆ {x | r x < z x} :=
    fun x hx ↦ (h0 hx).trans_lt (hv x).1
  refine ⟨_, g, (isOpen_lt r.continuous hz).union (isOpen_lt hz r.continuous),
    hF'.trans subset_union_left, hg.union_of_isOpen hg' (isOpen_lt r.continuous hz)
      (isOpen_lt hz r.continuous), fun x hx ↦ (ite_eq_left (hF' hx)).trans (hbf hx),
    fun x hx ↦ Subtype.ext (le_antisymm (le_of_not_gt fun h ↦ hx (Or.inr h))
      (le_of_not_gt fun h ↦ hx (Or.inl h)))⟩

omit [NormalSpace X] in
/-- The extension preorder implies inclusion of the classes of weakly
infinite-dimensional spaces modulo compact ANRs. -/
public theorem proved4603 : FedorchukExtPreorderImpliesWidInclusion := by
  classical
  apply compact_iff.2
  intro L M X _ _ _ hL hM hle hc ht hw
  have := hM.1
  have := hM.2.1
  have := hM.2.2.1
  let := metrizableSpaceMetric M
  refine isLWid_iff.2 ⟨inferInstance, inferInstance, fun F f hf ↦ ?_⟩
  obtain ⟨e, he⟩ := Metric.PiNatEmbed.exists_embedding_to_hilbert_cube (X := M)
  obtain ⟨b, hb⟩ := code he.continuous (hf 0).1 (hf 0).2
  choose r hr using fun i : ℕ ↦ cutoff hM (hf (i + 1)).1 (hf (i + 1)).2
  let R (n j : ℕ) : C(X, Cube) :=
    ⟨fun x i ↦ r (Nat.pair n (Nat.pair j i)) x, continuous_pi fun i ↦ (r _).continuous⟩
  obtain ⟨v, q, Y, hY, ha, hq, hs⟩ := factor hL hw b R
  have : CompactSpace Y := isCompact_iff_compactSpace.1 hY.isCompact
  obtain ⟨W, w, ho, hFW, hw', hwf, hsub⟩ := recover hM he hY
    (hle Y inferInstance inferInstance ha) (hf 0).1 (hf 0).2
    (fun x hx ↦ (hq x).trans (hb x hx))
  let V (m : ℕ) : C(X, unitInterval) :=
    ⟨fun x ↦ v m.unpair.1 m.unpair.2.unpair.1 x m.unpair.2.unpair.2,
      (continuous_apply _).comp (v _ _).continuous⟩
  choose U g hU hFU hg hgf hv using fun m ↦ hr m (V m)
  let A : ℕ → Set X := fun i ↦ Nat.casesOn i W U
  let a : ℕ → X → M := fun i ↦ Nat.casesOn i w g
  have hA : ∀ i, IsOpen (A i) ∧ F i ⊆ A i ∧ ContinuousOn (a i) (A i) ∧ EqOn (a i) (f i) (F i)
    | 0 => ⟨ho, hFW, hw', hwf⟩
    | i + 1 => ⟨hU i, hFU i, hg i, hgf i⟩
  have hcov : univ ⊆ ⋃ i, A i := by
    intro x _
    by_contra h
    refine h (mem_iUnion.2 ⟨0, hsub (hs x fun n j ↦ funext fun i ↦ ?_)⟩)
    have heq := hv (Nat.pair n (Nat.pair j i)) x fun hx ↦
      h (mem_iUnion.2 ⟨Nat.pair n (Nat.pair j i) + 1, hx⟩)
    simpa [V, R, scale] using heq
  obtain ⟨s, hs⟩ := isCompact_univ.elim_finite_subcover A (fun i ↦ (hA i).1) hcov
  let z : Fin s.card → ℕ := Subtype.val ∘ s.equivFin.symm
  refine ⟨s.card, z, Subtype.val_injective.comp s.equivFin.symm.injective, A ∘ z,
    a ∘ z, fun i ↦ hA _, eq_univ_of_forall fun x ↦ ?_⟩
  obtain ⟨i, hi, hx⟩ := mem_iUnion₂.1 (hs (mem_univ x))
  exact mem_iUnion.2 ⟨s.equivFin ⟨i, hi⟩, by simpa [z] using hx⟩

open JoinCoord

private theorem spheres (n : ℕ) : ∃ (S : Type) (_ : TopologicalSpace S),
    IsCompactPolyhedron S ∧ IsOrdinaryANR S ∧ JoinRaise.Ext (n + 1) S := by
  have hp := CircleExtensor.isCompactPolyhedron_bool
  have hb := nbhdExt_of_isANRCompact (isANRCompact_of_isCompactPolyhedron hp)
  induction n with
  | zero =>
    refine ⟨Bool, inferInstance, hp, isOrdinaryANR_of_split hp
      (σ := fun b ↦ if b then 1 else 0) continuous_of_discreteTopology
      (fun b ↦ by cases b <;> simp) (a := false) (b := true) rfl rfl, JoinRaise.ext_one hb⟩
  | succ n ih =>
    obtain ⟨S, t, hS, ho, he⟩ := ih
    have ha := isANRCompact_of_isCompactPolyhedron hS
    have := ha.1
    have := ha.2.1
    exact ⟨TopJoin Bool S, inferInstance, isCompactPolyhedron_join hp hS,
      TbeOp4609.proved S hS ho, JoinRaise.Ext.join hb (nbhdExt_of_isANRCompact ha) he⟩

/-- The extension predecessors of ordinary polyhedra are exactly the members of efd-C. -/
public theorem efd_iff (L : Type) [TopologicalSpace L] (hL : IsANRCompact L) :
    IsEfdC L ↔ ∃ (M : Type) (_ : TopologicalSpace M),
      IsCompactPolyhedron M ∧ IsOrdinaryANR M ∧ ExtLe L M := by
  constructor
  · intro he
    have h := EfdClass.nice_of_isEfdC hL he
    have := h.nonempty
    obtain ⟨n, hn⟩ := EfdClass.exists_bound h.nbhdExt h.finExt
    obtain ⟨S, t, hp, ho, hs⟩ := spheres n
    refine ⟨S, t, hp, ho, fun X _ hc hm ha ↦ hs X ?_⟩
    refine (GeneralPosition.cut_iff_covering isClosed_univ).2 ?_
    exact TopologyByExample.Homeomorph.coveringDimLe_of_homeomorph
      (_root_.Homeomorph.Set.univ X).symm (DimBasic.coveringDimLe_iff.1 (hn X hc hm ha))
  · rintro ⟨M, _, hp, ho, he⟩
    have hm := TbeOp4491.proved M (isANRCompact_of_isCompactPolyhedron hp) ho
    exact EfdClass.Nice.isEfdC ⟨hL.1, hL.2.1, hL.2.2.1, nbhdExt_of_isANRCompact hL,
      fun X _ hc ht ha ↦ hm X hc ht ⟨0, he X hc ht ha⟩⟩

/-- Downward closure is exactly the reverse inclusion to TBE-OP-4491. -/
public theorem downward_iff : FedorchukExtPreorderPreservesOrdinaryDownward ↔
    ∀ (L : Type) [TopologicalSpace L], IsANRCompact L → IsEfdC L → IsOrdinaryANR L := by
  constructor
  · intro h L _ hL he
    obtain ⟨M, _, hp, ho, hle⟩ := (efd_iff L hL).1 he
    exact h L M hL (isANRCompact_of_isCompactPolyhedron hp) hle ho
  · intro h L M _ _ hL hM hle ho
    have hE := TbeOp4491.proved M hM ho
    exact h L hL (EfdClass.Nice.isEfdC ⟨hL.1, hL.2.1, hL.2.2.1, nbhdExt_of_isANRCompact hL,
      fun X _ hc ht ha ↦ hE X hc ht ⟨0, hle X hc ht ha⟩⟩)

/-- A positive answer to TBE-OP-4603 would imply a positive answer to TBE-OP-4703. -/
public theorem downward_of_inclusion (h : FedorchukExtPreorderImpliesWidInclusion) :
    FedorchukExtPreorderPreservesOrdinaryDownward := by
  intro L M _ _ hL hM hle ho X _
  exact ⟨fun hx ↦ (ho X).1 (h L M X hL hM hle hx), isLWid_of_isSmirnovWid hL⟩

/-- A positive answer to TBE-OP-4703 would imply a positive answer to TBE-OP-4706. -/
public theorem join_of_downward (h : FedorchukExtPreorderPreservesOrdinaryDownward) :
    FedorchukJoinOfOrdinaryPolyhedraIsOrdinary := by
  intro L M _ _ hL hM h₁ h₂
  have ha := isANRCompact_of_isCompactPolyhedron hL
  have hb := isANRCompact_of_isCompactPolyhedron hM
  exact downward_iff.1 h (TopJoin L M)
    (isANRCompact_of_isCompactPolyhedron (isCompactPolyhedron_join hL hM))
    (EfdClass.op4490 L M ha hb (TbeOp4491.proved L ha h₁) (TbeOp4491.proved M hb h₂))

/-- Ordinariness of compact ANRs is downward closed for the extension preorder. -/
public theorem proved4703 : FedorchukExtPreorderPreservesOrdinaryDownward :=
  downward_of_inclusion proved4603

/-- The join of two ordinary compact polyhedra is ordinary. -/
public theorem proved4706 : FedorchukJoinOfOrdinaryPolyhedraIsOrdinary :=
  join_of_downward proved4703

end TopologyByExample.OpenProblems.Resolved.TbeOp4603
