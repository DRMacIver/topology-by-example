/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ3
import Mathlib.Topology.Instances.EReal.Lemmas
import TopologyByExample.OpenProblems.Resolved.StrongSCpNetwork
import TopologyByExample.OpenProblems.Resolved.TwinLines
import TopologyByExample.Theorems.Disconnectedness
import TopologyByExample.Theorems.GDeltaProperties
import TopologyByExample.OpenProblems.Resolved.DenseConvergence

/-!
# A first countable compact space with convergent sequences in all dense function spaces

Assume the continuum hypothesis and let `S` be a locally compact and locally countable refinement of
the real line whose finite powers are hereditarily separable. Such refinements are due to
Juhász, Kunen and Rudin. Let `X` be the set of all pairs `(p, ∞)`, where `p` is an extended real
number, and all pairs `(x, x)`, where `x` is a point of `S`, as a subspace of the product of the
extended real line and the one-point compactification of `S`. This space is compact, first
countable and not scattered, and its finite powers are hereditarily separable. So `C_p(X)` is
hereditarily Lindelöf. The pairs `(p, ∞)` form a closed second countable subspace whose complement
is uncountable and locally countable. Hence every dense subspace of `C_p(X)` contains a nontrivial
convergent sequence.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Topology Filter TopologicalSpace Function

noncomputable section

namespace TopologyByExample.OpenProblems.Resolved.CompactLine

open CHLine

/-! ### Hereditary separability -/

/-- The product of a hereditarily separable and a second countable space is hereditarily
separable. -/
private theorem hereditarilySeparable_prod {S Q : Type*} [TopologicalSpace S] [TopologicalSpace Q]
    [HereditarilySeparableSpace S] [SecondCountableTopology Q] :
    HereditarilySeparableSpace (S × Q) := by
  refine ⟨fun A ↦ ?_⟩
  let T (B : Set Q) : Set S := {s | ∃ q ∈ B, (s, q) ∈ A}
  have hT (B : Set Q) : ∃ t : Set (T B), t.Countable ∧ Dense t := by
    have : SeparableSpace (T B) := HereditarilySeparableSpace.out _
    exact exists_countable_dense _
  choose t htc htd using hT
  choose q hqB hqA using fun (B : Set Q) (s : T B) ↦ s.property
  let D : Set A := ⋃ B ∈ countableBasis Q, (fun s : T B ↦ ⟨(s.val, q B s), hqA B s⟩) '' t B
  refine ⟨D, (countable_countableBasis Q).biUnion fun B _ ↦ (htc B).image _, ?_⟩
  rintro ⟨⟨s, r⟩, hsr⟩
  refine mem_closure_iff_nhds.mpr fun O hO ↦ ?_
  obtain ⟨O', hO', hOO⟩ := mem_nhds_induced _ _ _ |>.mp hO
  obtain ⟨U, hU, V, hV, hUV⟩ := mem_nhds_prod_iff.mp hO'
  obtain ⟨B, hB, hrB, hBV⟩ := (isBasis_countableBasis Q).mem_nhds_iff.mp hV
  obtain ⟨z, hzU, hzt⟩ := mem_closure_iff_nhds.mp (htd B ⟨s, r, hrB, hsr⟩) _
    (continuous_subtypeVal.continuousAt.preimage_mem_nhds hU)
  exact ⟨⟨(z.val, q B z), hqA B z⟩, hOO (hUV ⟨hzU, hBV (hqB B z)⟩),
    mem_biUnion hB (mem_image_of_mem _ hzt)⟩

private theorem hereditarilySeparable_of_surjective {S Q : Type*} [TopologicalSpace S]
    [TopologicalSpace Q] [HereditarilySeparableSpace S] {f : S → Q} (hf : Continuous f)
    (hs : Surjective f) : HereditarilySeparableSpace Q := by
  refine ⟨fun A ↦ ?_⟩
  have : SeparableSpace (f ⁻¹' A) := HereditarilySeparableSpace.out _
  have h : Surjective (A.restrictPreimage f) := A.restrictPreimage_surjective hs
  exact h.denseRange.separableSpace (hf.restrictPreimage (s := A))

/-! ### The space -/

variable (d : Data All)

/-- The points of the space, as pairs of an extended real number and a point of the one-point
compactification of the refined line. -/
private def carrier : Set (EReal × OnePoint (Line d)) :=
  range (fun p : EReal ↦ (p, OnePoint.infty)) ∪
    range fun x : Line d ↦ (((val d x : ℝ) : EReal), (x : OnePoint (Line d)))

variable {d}

/-- The point at infinity of an extended real number. -/
private def top (p : EReal) : carrier d := ⟨(p, OnePoint.infty), .inl (mem_range_self p)⟩

/-- The point of the refined line. -/
private def pnt (x : Line d) : carrier d := ⟨_, .inr (mem_range_self x)⟩

private theorem continuous_top : Continuous (top (d := d)) :=
  (continuous_id.prodMk continuous_const).subtype_mk _

private theorem continuous_pnt : Continuous (pnt (d := d)) :=
  ((continuous_coe_real_ereal.comp continuous_val).prodMk OnePoint.continuous_coe).subtype_mk _

private theorem top_injective : Injective (top (d := d)) := fun _ _ h ↦
  congrArg (fun q ↦ q.val.1) h

private theorem pnt_injective : Injective (pnt (d := d)) := fun _ _ h ↦
  OnePoint.coe_injective (congrArg (fun q ↦ q.val.2) h)

private theorem compl_range_top : (range (top (d := d)))ᶜ = range pnt := by
  ext ⟨q, hq⟩
  obtain ⟨p, rfl⟩ | ⟨x, rfl⟩ := hq
  · refine iff_of_false (fun h ↦ h ⟨p, rfl⟩) ?_
    rintro ⟨x, hx⟩
    exact OnePoint.coe_ne_infty x (congrArg (fun q ↦ q.val.2) hx)
  · refine iff_of_true ?_ ⟨x, rfl⟩
    rintro ⟨p, hp⟩
    exact OnePoint.infty_ne_coe x (congrArg (fun q ↦ q.val.2) hp)

private theorem isClosed_carrier : IsClosed (carrier d) := by
  refine isOpen_compl_iff.mp (isOpen_iff_mem_nhds.mpr ?_)
  rintro ⟨p, y⟩ h
  induction y using OnePoint.rec with
  | infty => exact (h (.inl ⟨p, rfl⟩)).elim
  | coe x =>
    have hne : p ≠ ((val d x : ℝ) : EReal) := by
      rintro rfl
      exact h (.inr ⟨x, rfl⟩)
    obtain ⟨U, V, hU, hV, hpU, hxV, hUV⟩ := t2_separation hne
    have hV' : ((↑) : Line d → OnePoint (Line d)) '' {z | ((val d z : ℝ) : EReal) ∈ V} ∈
        𝓝 (x : OnePoint (Line d)) :=
      (OnePoint.isOpenEmbedding_coe.isOpenMap _
        (hV.preimage (continuous_coe_real_ereal.comp continuous_val))).mem_nhds ⟨x, hxV, rfl⟩
    filter_upwards [prod_mem_nhds (hU.mem_nhds hpU) hV']
    rintro ⟨_, _⟩ ⟨hq, z, hz, rfl⟩ (⟨p, hp⟩ | ⟨w, hw⟩)
    · exact OnePoint.infty_ne_coe z (congrArg Prod.snd hp)
    · obtain rfl : w = z := OnePoint.coe_injective (congrArg Prod.snd hw)
      obtain rfl := congrArg Prod.fst hw
      exact disjoint_left.mp hUV hq hz

private theorem compactSpace : CompactSpace (carrier d) :=
  isCompact_iff_compactSpace.mp isClosed_carrier.isCompact

private theorem powers (n : ℕ) : HereditarilySeparableSpace (Fin n → carrier d) := by
  let F (q : Line d × EReal × Bool) : carrier d := if q.2.2 = true then pnt q.1 else top q.2.1
  have hF : Continuous F := by
    have hcl : IsClopen {q : Line d × EReal × Bool | q.2.2 = true} :=
      (isClopen_discrete {true}).preimage (continuous_snd.comp continuous_snd)
    refine Continuous.if (fun q hq ↦ ?_) (continuous_pnt.comp continuous_fst)
      (continuous_top.comp (continuous_fst.comp continuous_snd))
    rw [hcl.frontier_eq] at hq
    exact hq.elim
  let G (q : (Fin n → Line d) × (Fin n → EReal × Bool)) (i : Fin n) : carrier d :=
    F (q.1 i, q.2 i)
  have hG : Continuous G := continuous_pi fun i ↦ hF.comp
    (((continuous_apply i).comp continuous_fst).prodMk ((continuous_apply i).comp continuous_snd))
  have hs : Surjective G := by
    intro f
    have h (i : Fin n) : ∃ q, F q = f i := by
      by_cases hi : f i ∈ range (top (d := d))
      · obtain ⟨p, hp⟩ := hi
        exact ⟨(pt d 0, p, false), hp⟩
      · obtain ⟨x, hx⟩ := compl_range_top.subset hi
        exact ⟨(x, 0, true), hx⟩
    choose q hq using h
    exact ⟨(fun i ↦ (q i).1, fun i ↦ (q i).2), funext hq⟩
  have : HereditarilySeparableSpace (Fin n → Line d) := ⟨separable_power (fun _ ↦ trivial) n⟩
  have : HereditarilySeparableSpace ((Fin n → Line d) × (Fin n → EReal × Bool)) :=
    hereditarilySeparable_prod
  exact hereditarilySeparable_of_surjective hG hs

private theorem isGδ_singleton [T2Space (Line d)] [WeaklyLocallyCompactSpace (Line d)]
    (hd : ∀ x, IsCompact (nbd (pt d x) 0)) (q : carrier d) : IsGδ {q} := by
  have h1 (p : EReal) : IsGδ {q : carrier d | q.val.1 = p} :=
    (IsGδ.singleton p).preimage (continuous_fst.comp continuous_subtypeVal)
  have h2 {U : Set (OnePoint (Line d))} (hU : IsOpen U) : IsGδ {q : carrier d | q.val.2 ∈ U} :=
    (hU.preimage (continuous_snd.comp continuous_subtypeVal)).isGδ
  by_cases hq : q ∈ range (top (d := d))
  · obtain ⟨p, rfl⟩ := hq
    obtain ⟨N, hN, hNi, hNp⟩ : ∃ N : Set (OnePoint (Line d)), IsClosed N ∧ OnePoint.infty ∉ N ∧
        ∀ x : Line d, ((val d x : ℝ) : EReal) = p → (x : OnePoint (Line d)) ∈ N := by
      by_cases hp : ∃ x : Line d, ((val d x : ℝ) : EReal) = p
      · obtain ⟨x, rfl⟩ := hp
        refine ⟨(↑) '' nbd (pt d x) 0, ((hd x).image OnePoint.continuous_coe).isClosed, ?_, ?_⟩
        · rintro ⟨y, -, hy⟩
          exact OnePoint.coe_ne_infty y hy
        · intro y hy
          obtain rfl : y = x := val_injective (EReal.coe_injective hy)
          exact ⟨y, self_mem_nbd _ _, rfl⟩
      · exact ⟨∅, isClosed_empty, notMem_empty _, fun x hx ↦ (hp ⟨x, hx⟩).elim⟩
    convert (h1 p).inter (h2 hN.isOpen_compl)
    refine (eq_singleton_iff_unique_mem.mpr ⟨mem_inter rfl hNi, ?_⟩).symm
    rintro ⟨q, ⟨r, rfl⟩ | ⟨x, rfl⟩⟩ ⟨hq1, hq2⟩
    · exact congrArg top hq1
    · exact (hq2 (hNp x hq1)).elim
  · obtain ⟨x, rfl⟩ := compl_range_top.subset hq
    have hx : pnt x ∈ {q : carrier d | q.val.1 = ((val d x : ℝ) : EReal)} ∩
        {q | q.val.2 ∈ range ((↑) : Line d → OnePoint (Line d))} := ⟨rfl, x, rfl⟩
    convert (h1 (val d x : ℝ)).inter (h2 OnePoint.isOpenEmbedding_coe.isOpen_range)
    refine (eq_singleton_iff_unique_mem.mpr ⟨hx, ?_⟩).symm
    rintro ⟨q, ⟨r, rfl⟩ | ⟨y, rfl⟩⟩ ⟨hq1, hq2⟩
    · obtain ⟨y, hy⟩ := hq2
      exact (OnePoint.coe_ne_infty y hy).elim
    · exact congrArg pnt (val_injective (EReal.coe_injective hq1))

private theorem not_scatteredSpace : ¬ScatteredSpace (carrier d) := by
  intro h
  have : ScatteredSpace EReal := .of_injective top_injective (continuous_top (d := d))
  have h1 := ScatteredSpace.eq_empty_of_preperfect (univ : Set EReal) fun x _ ↦ by
    rw [accPt_principal_iff_nhdsWithin]
    have : (univ : Set EReal) \ {x} = {x}ᶜ := (compl_eq_univ_sdiff _).symm
    rw [this]
    infer_instance
  exact univ_nonempty.ne_empty h1

/-- Under the continuum hypothesis there is a locally compact refinement of the real line with
hereditarily separable finite powers and countable compact neighbourhoods. -/
private theorem exists_line (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    ∃ d : Data All, (∀ x n, IsCompact (nbd (pt d x) n)) ∧ ∀ x, (nbd (pt d x) 0).Countable := by
  obtain ⟨d⟩ := exists_data (Sees := All) (fun _ ↦ trivial) (fun _ _ _ _ _ ↦ trivial) hCH
  obtain ⟨B, hB⟩ := exists_wf_recursion d.wo.wf (fun x B b ↦ Twin d B x b)
    (fun x B B' b h H ↦ H.congr h) fun x B h ↦ exists_twin_step h
  refine ⟨Twin.data hB false, Twin.isCompact hB false, fun x ↦ ?_⟩
  refine ((d.countable_lt x).insert x).mono fun y hy ↦ ?_
  exact ((hB x).nbhd false 0 y hy).imp id And.left

/-- Under the continuum hypothesis there is a first countable compact Hausdorff space `X` which is
not scattered such that every dense subspace of `C_p(X)` contains a nontrivial convergent
sequence. -/
private theorem exists_space (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    ∃ (X : Type) (_ : TopologicalSpace X), CompactSpace X ∧ T2Space X ∧ FirstCountableTopology X ∧
      ¬ScatteredSpace X ∧
        ∀ D : Set (CpSpace X), Dense D → HasNontrivialConvergentSequence D := by
  obtain ⟨d, hd, hdc⟩ := exists_line hCH
  have := t2Space (d := d)
  have : WeaklyLocallyCompactSpace (Line d) :=
    ⟨fun x ↦ ⟨nbd x 0, hd x 0, (isClopen_nbd x 0).isOpen.mem_nhds (self_mem_nbd x 0)⟩⟩
  have := compactSpace (d := d)
  have : HereditarilyLindelofSpace (CpSpace (carrier d)) := StrongSCpNetwork.cp_hl powers
  refine ⟨carrier d, inferInstance, inferInstance, inferInstance,
    firstCountable_of_weaklyLocallyCompact_of_gdeltaPoints (isGδ_singleton fun x ↦ hd x 0),
    not_scatteredSpace, fun D hD ↦ ?_⟩
  have htop := (continuous_top (d := d)).isClosedEmbedding top_injective
  have : SecondCountableTopology (range (top (d := d))) :=
    htop.isEmbedding.toHomeomorph.symm.isEmbedding.secondCountableTopology
  refine DenseConvergence.of_dense htop.isClosed_range (fun q hq ↦ ?_) (fun hc ↦ ?_) hD
  · obtain ⟨x, rfl⟩ := compl_range_top.subset hq
    refine ⟨(fun q ↦ q.val.2) ⁻¹' ((↑) '' nbd x 0), ?_, ((hdc x).image pnt).mono ?_⟩
    · refine (continuous_snd.comp continuous_subtypeVal).continuousAt.preimage_mem_nhds ?_
      exact (OnePoint.isOpenEmbedding_coe.isOpenMap _ (isClopen_nbd x 0).isOpen).mem_nhds
        ⟨x, self_mem_nbd x 0, rfl⟩
    · rintro ⟨q, ⟨r, rfl⟩ | ⟨y, rfl⟩⟩ ⟨z, hz, hzy⟩
      · exact (OnePoint.coe_ne_infty z hzy).elim
      · obtain rfl : z = y := OnePoint.coe_injective hzy
        exact ⟨z, hz, rfl⟩
  · rw [compl_range_top] at hc
    have := hc.to_subtype
    have h1 : Countable (Line d) :=
      (rangeFactorization_injective.mpr (pnt_injective (d := d))).countable
    exact Cardinal.not_countable_real (@countable_univ ℝ h1)

/-- Under the continuum hypothesis there is a compact Hausdorff space `X` which is not scattered
such that `C_p(X)` has no dense subspace without nontrivial convergent sequences. -/
public theorem op1088 (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    ¬ QagtPartQ3.TkachukNonScatteredCompactCpDenseNoConvSeq := by
  intro h
  obtain ⟨X, _, hc, ht, -, hs, hX⟩ := exists_space hCH
  obtain ⟨D, hD, hD'⟩ := h X hc ht hs
  exact hD' (hX D hD)

/-- Under the continuum hypothesis there is a first countable compact Hausdorff space `X` which is
not scattered such that `C_p(X)` has no dense subspace without nontrivial convergent sequences. -/
public theorem op3174 (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    ¬ QagtPartQ3.TkachukNonScatteredFirstCountableCompactCpDenseNoConvSeq := by
  intro h
  obtain ⟨X, _, hc, ht, hf, hs, hX⟩ := exists_space hCH
  obtain ⟨D, hD, hD'⟩ := h X hc ht hf hs
  exact hD' (hX D hD)

end TopologyByExample.OpenProblems.Resolved.CompactLine
