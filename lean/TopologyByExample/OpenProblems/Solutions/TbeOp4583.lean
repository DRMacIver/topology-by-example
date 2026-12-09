/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.RecentProgress3Part1
public import TopologyByExample.OpenProblems.Solutions.TbeOp4583.HomeoGroup
public import TopologyByExample.OpenProblems.Solutions.TbeOp4583.Shift

/-!
# The Möbius band is not M-compact

Question 4.28 of Dikranjan and Megrelishvili's survey *Minimality conditions in topological
groups* (in *Recent Progress in General Topology III*) asks whether the compact Möbius band is
M-compact, that is, whether its homeomorphism group with the compact-open topology is a minimal
topological group. X. Chang and P. Gartside answered it negatively (*Minimum topological group
topologies*, J. Pure Appl. Algebra 221 (2017); the arXiv version arXiv:1510.07161v1 was read,
Theorem 5 and Corollary 6): for a compact manifold `M` with nonempty boundary `C`, the
compact-open topology on `H(M)` can be "shrunk around `C`" (their Theorem 5) to a Hausdorff group
topology, which is strictly coarser because the criterion for equality in their Theorem 5 (3)
fails; the paper calls this last step straightforward and does not write it out.

We follow their idea, in a slightly different presentation. Let `O` be the complement of the
edge of the Möbius band. Instead of their neighbourhood base we use the topology on
`G = H(Mob)` induced by `g ↦ (g|O, g⁻¹|O) ∈ C(O, O) × C(O, O)` (compact-open topologies);
for this choice the group axioms reduce to the continuity of composition on `C(O, O)`, `O` being
locally compact. The edge is defined intrinsically (`edgeSet`, the closure of the points at which
small punctured loops are null-homotopic in small punctured neighbourhoods), which makes its
invariance under all homeomorphisms automatic; that it contains the bottom edge and misses the
interior of the square rests on the two-dimensional Brouwer fixed point theorem. The new topology
is Hausdorff because `O` is dense, coarser because restriction is continuous, and strictly coarser
because the edge-sliding homeomorphisms `shiftHomeo a` converge to the identity in it as `a → 0`
but not in the compact-open topology.

The arrangement (induced topology instead of the neighbourhood base, the intrinsic edge in place
of the manifold boundary, the explicit polynomial model `Mob` and the explicit sliding
homeomorphisms) is ours; the underlying idea is Chang and Gartside's. The catalogue statement
quantifies over every quotient of the square by the Möbius identifications, so a single model
suffices for the negative answer.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function unitInterval

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4583

open HomeoGroup

/-- The complement of the edge of the Möbius band. -/
abbrev Inner : Type := {x : Mob // x ∉ edgeSet}

/-- The complement of the edge is locally compact. -/
instance : LocallyCompactSpace Inner :=
  isClosed_edgeSet.isOpen_compl.locallyCompactSpace

/-- A homeomorphism of the Möbius band maps the complement of the edge into itself. -/
theorem apply_not_mem_edgeSet (g : HomeoGroup Mob) (x : Inner) : g x.val ∉ edgeSet := by
  have := apply_mem_edgeSet_iff g.toHomeomorph x.val
  rw [coe_toHomeomorph] at this
  exact fun h ↦ x.property (this.1 h)

/-- The restriction of a homeomorphism to the complement of the edge. -/
def res (g : HomeoGroup Mob) : C(Inner, Inner) :=
  ⟨fun x ↦ ⟨g x.val, apply_not_mem_edgeSet g x⟩,
    (g.toContinuousMap.continuous.comp continuous_subtypeVal).subtype_mk _⟩

/-- `res` on points. -/
@[simp]
theorem res_apply (g : HomeoGroup Mob) (x : Inner) : (res g x).val = g x.val := rfl

/-- `res` is multiplicative. -/
theorem res_mul (a b : HomeoGroup Mob) : res (a * b) = (res a).comp (res b) := rfl

/-- The map `g ↦ (g|O, g⁻¹|O)` defining the coarser topology. -/
def rho (g : HomeoGroup Mob) : C(Inner, Inner) × C(Inner, Inner) := (res g, res g⁻¹)

/-- `rho` is injective, because the complement of the edge is dense. -/
theorem injective_rho : Injective rho := by
  intro a b h
  have h1 : res a = res b := congrArg Prod.fst h
  have heq : (a : Mob → Mob) = b := by
    refine Continuous.ext_on dense_compl_edgeSet a.toContinuousMap.continuous
      b.toContinuousMap.continuous fun x hx ↦ ?_
    have := congrArg (fun f : C(Inner, Inner) ↦ (f ⟨x, hx⟩).val) h1
    simpa using this
  exact DFunLike.coe_injective heq

/-- The coarser topology on `H(Mob)`, induced by `rho`. -/
abbrev coarseTop : TopologicalSpace (HomeoGroup Mob) := TopologicalSpace.induced rho inferInstance

/-- The group `H(Mob)` with the coarser topology (a type synonym). -/
def Coarse : Type := HomeoGroup Mob

/-- The group structure on `Coarse`. -/
instance : Group Coarse := inferInstanceAs (Group (HomeoGroup Mob))

/-- The coarser topology on the synonym. -/
instance : TopologicalSpace Coarse := coarseTop

/-- The identity map from `Coarse` to `HomeoGroup Mob`. -/
def ofC (g : Coarse) : HomeoGroup Mob := g

/-- `ofC` is multiplicative. -/
theorem ofC_mul (a b : Coarse) : ofC (a * b) = ofC a * ofC b := rfl

/-- `ofC` commutes with inversion. -/
theorem ofC_inv (a : Coarse) : ofC a⁻¹ = (ofC a)⁻¹ := rfl

/-- `rho ∘ ofC` is continuous. -/
theorem continuous_rhoC : Continuous fun g : Coarse ↦ rho (ofC g) := continuous_induced_dom

/-- The first component `g ↦ g|O` is continuous for the coarser topology. -/
theorem continuous_resC : Continuous fun g : Coarse ↦ res (ofC g) :=
  continuous_fst.comp continuous_rhoC

/-- The second component `g ↦ g⁻¹|O` is continuous for the coarser topology. -/
theorem continuous_resInvC : Continuous fun g : Coarse ↦ res (ofC g)⁻¹ :=
  continuous_snd.comp continuous_rhoC

/-- `Coarse` is a topological group. -/
instance : IsTopologicalGroup Coarse where
  continuous_mul := by
    refine continuous_induced_rng.2 (Continuous.prodMk ?_ ?_)
    · have : (fun p : Coarse × Coarse ↦ res (ofC (p.1 * p.2))) =
          fun p ↦ (res (ofC p.1)).comp (res (ofC p.2)) := rfl
      change Continuous fun p : Coarse × Coarse ↦ res (ofC (p.1 * p.2))
      rw [this]
      exact ContinuousMap.continuous_comp'.comp
        ((continuous_resC.comp continuous_snd).prodMk (continuous_resC.comp continuous_fst))
    · have : (fun p : Coarse × Coarse ↦ res (ofC (p.1 * p.2))⁻¹) =
          fun p ↦ (res (ofC p.2)⁻¹).comp (res (ofC p.1)⁻¹) := by
        funext p
        rw [ofC_mul, mul_inv_rev]
        rfl
      change Continuous fun p : Coarse × Coarse ↦ res (ofC (p.1 * p.2))⁻¹
      rw [this]
      exact ContinuousMap.continuous_comp'.comp
        ((continuous_resInvC.comp continuous_fst).prodMk
          (continuous_resInvC.comp continuous_snd))
  continuous_inv := by
    refine continuous_induced_rng.2 (Continuous.prodMk ?_ ?_)
    · exact continuous_resInvC
    · change Continuous fun g : Coarse ↦ res (ofC g⁻¹)⁻¹
      simp only [ofC_inv, inv_inv]
      exact continuous_resC

/-- `Coarse` is Hausdorff. -/
instance : T2Space Coarse := by
  have hemb : IsEmbedding fun g : Coarse ↦ rho (ofC g) :=
    ⟨⟨rfl⟩, fun a b h ↦ injective_rho h⟩
  exact hemb.t2Space

/-- The coarser topology is a group topology. -/
theorem isTopologicalGroup_coarseTop : @IsTopologicalGroup (HomeoGroup Mob) coarseTop _ :=
  (inferInstance : IsTopologicalGroup Coarse)

/-- The coarser topology is Hausdorff. -/
theorem t2Space_coarseTop : @T2Space (HomeoGroup Mob) coarseTop :=
  (inferInstance : T2Space Coarse)

/-- Restriction to the complement of the edge is continuous for the compact-open topology. -/
theorem continuous_res : Continuous res := by
  let ι : C(Inner, Mob) := ⟨Subtype.val, continuous_subtypeVal⟩
  have hι : IsEmbedding (ContinuousMap.comp ι : C(Inner, Inner) → C(Inner, Mob)) :=
    ContinuousMap.isEmbedding_postcomp ι IsEmbedding.subtypeVal
  rw [hι.continuous_iff]
  have : (ContinuousMap.comp ι ∘ res) = fun g : HomeoGroup Mob ↦ g.toContinuousMap.comp ι := rfl
  rw [this]
  exact (ContinuousMap.continuous_precomp ι).comp continuous_toContinuousMap

/-- The compact-open topology is finer than the coarser topology. -/
theorem le_coarseTop : (inferInstance : TopologicalSpace (HomeoGroup Mob)) ≤ coarseTop := by
  exact continuous_iff_le_induced.1 (continuous_res.prodMk (continuous_res.comp continuous_inv))

/-- The edge-sliding homeomorphisms, indexed by `n`, with `a = 1 / (n + 2)`. -/
def gShift (n : ℕ) : HomeoGroup Mob := shiftHomeo (seqA n) (seqA_mem n).1

/-- A compact subset of the complement of the edge stays at positive height. -/
theorem exists_height_pos (K : Set Inner) (hK : IsCompact K) :
    ∃ δ > 0, ∀ x ∈ K, ∀ p : I × I, mobQ p = x.val → δ ≤ (p.2 : ℝ) := by
  have hL : IsCompact (Subtype.val '' K : Set Mob) := hK.image continuous_subtypeVal
  let P : Set (I × I) := mobQ ⁻¹' (Subtype.val '' K)
  have hP : IsCompact P := (hL.isClosed.preimage continuous_mobQ).isCompact
  rcases P.eq_empty_or_nonempty with hPe | hPne
  · refine ⟨1, one_pos, fun x hx p hp ↦ ?_⟩
    have : p ∈ P := ⟨x, hx, hp.symm⟩
    rw [hPe] at this
    exact this.elim
  obtain ⟨p₀, hp₀, hmin⟩ := hP.exists_isMinOn hPne
    (continuous_subtypeVal.comp continuous_snd).continuousOn
  refine ⟨(p₀.2 : ℝ), ?_, fun x hx p hp ↦ hmin ⟨x, hx, hp.symm⟩⟩
  rcases lt_or_eq_of_le p₀.2.property.1 with h | h
  · exact h
  · exfalso
    obtain ⟨x, hx, hxp⟩ := hp₀
    have h0 : p₀.2 = 0 := Subtype.ext h.symm
    have hmem := mobQ_bottom_mem_edgeSet p₀.1
    rw [← h0, Prod.mk.eta, ← hxp] at hmem
    exact x.property hmem

/-- Eventually `gShift n` and its inverse fix every point of a compact subset of the complement
of the edge. -/
theorem eventually_gShift_fix (K : Set Inner) (hK : IsCompact K) :
    ∀ᶠ n in atTop, ∀ x ∈ K, gShift n x.val = x.val ∧ (gShift n)⁻¹ x.val = x.val := by
  obtain ⟨δ, hδ, hK⟩ := exists_height_pos K hK
  filter_upwards [tendsto_seqA.eventually (gt_mem_nhds hδ)] with n hn x hx
  obtain ⟨p, hp⟩ := surjective_mobQ x.val
  have hfix : gShift n x.val = x.val := by
    rw [← hp]
    exact shiftHomeo_apply_of_le _ _ p (hn.le.trans (hK x hx p hp))
  refine ⟨hfix, ?_⟩
  conv_lhs => rw [← hfix]
  exact inv_apply_self _ _

/-- A sequence of restrictions that eventually agrees with `res g` on every compact set tends to
`res g`. -/
theorem tendsto_res_of_eventually {u : ℕ → HomeoGroup Mob} {g : HomeoGroup Mob}
    (h : ∀ K : Set Inner, IsCompact K → ∀ᶠ n in atTop, ∀ x ∈ K, u n x.val = g x.val) :
    Tendsto (fun n ↦ res (u n)) atTop (𝓝 (res g)) := by
  rw [ContinuousMap.tendsto_nhds_compactOpen]
  intro K hK U _ hKU
  filter_upwards [h K hK] with n hn x hx
  have : res (u n) x = res g x := Subtype.ext (hn x hx)
  rw [this]
  exact hKU hx

/-- The edge-sliding homeomorphisms converge to the identity in the coarser topology. -/
theorem tendsto_gShift_coarse :
    @Tendsto ℕ (HomeoGroup Mob) gShift atTop (@nhds _ coarseTop 1) := by
  change Tendsto gShift atTop (@nhds _ (TopologicalSpace.induced rho inferInstance) 1)
  rw [nhds_induced, tendsto_comap_iff]
  refine Tendsto.prodMk_nhds ?_ ?_
  · exact tendsto_res_of_eventually fun K hK ↦ (eventually_gShift_fix K hK).mono
      fun n hn x hx ↦ (hn x hx).1
  · exact tendsto_res_of_eventually fun K hK ↦ (eventually_gShift_fix K hK).mono
      fun n hn x hx ↦ (hn x hx).2

/-- The coarser topology is strictly coarser than the compact-open topology. -/
theorem coarseTop_ne : coarseTop ≠ (inferInstance : TopologicalSpace (HomeoGroup Mob)) := by
  intro heq
  have h1 : Tendsto gShift atTop (𝓝 (1 : HomeoGroup Mob)) := by
    have := tendsto_gShift_coarse
    rwa [heq] at this
  have hev : Continuous fun g : HomeoGroup Mob ↦ g edgePt :=
    (continuous_eval_const (F := C(Mob, Mob)) edgePt).comp continuous_toContinuousMap
  have h2 := (hev.tendsto 1).comp h1
  have h3 : (fun g : HomeoGroup Mob ↦ g edgePt) ∘ gShift = fun _ ↦ edgePt' := by
    funext n
    exact shiftHomeo_edgePt _ _
  rw [h3] at h2
  exact edgePt_ne (tendsto_nhds_unique tendsto_const_nhds h2).symm

/-- The homeomorphism group of the Möbius band, with the compact-open topology, is not a minimal
topological group. -/
theorem not_isMinimalGroup : ¬ IsMinimalGroup (HomeoGroup Mob) := by
  rintro ⟨-, -, hmin⟩
  exact coarseTop_ne (hmin coarseTop le_coarseTop isTopologicalGroup_coarseTop t2Space_coarseTop)

/-- **TBE-OP-4583** (Dikranjan–Megrelishvili, Question 4.28, Möbius band): the Möbius band is not
M-compact (Chang–Gartside, Corollary 6). -/
theorem disproved : ¬ RecentProgress3Part1.MobiusBandIsMCompact := by
  intro h
  exact not_isMinimalGroup (h Mob mobQ isQuotientMap_mobQ mobQ_eq_iff (HomeoGroup Mob) homeoBij
    inferInstance homeoBij_one homeoBij_mul)

end TopologyByExample.OpenProblems.Solutions.TbeOp4583
