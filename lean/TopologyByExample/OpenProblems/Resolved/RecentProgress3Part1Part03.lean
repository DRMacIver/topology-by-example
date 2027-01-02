/-
Copyright (c) 2026 Lucas Wiman, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman, Deklan Webster
-/
module

public import Mathlib.Tactic.Group
public import Mathlib.Analysis.CStarAlgebra.Classes
public import TopologyByExample.Theorems.Consolidated.GeneralLayer027
public import TopologyByExample.Theorems.Consolidated.TbeOp2656
public import TopologyByExample.OpenProblems.Resolved.Helpers.GeneralLayer012
public import TopologyByExample.OpenProblems.Resolved.Helpers.TbeOp0322
public import TopologyByExample.OpenProblems.Resolved.RecentProgress3Part1
public import TopologyByExample.OpenProblems.Resolved.RecentProgress3Part1Part02

/-!
# Consolidated module `TopologyByExample.OpenProblems.Resolved.RecentProgress3Part1Part03`

Consolidated from 24 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TbeOp4583.lean
section _Consolidated_001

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
    simpa only [res_apply] using this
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

end
end _Consolidated_001

-- Source: TbeOp0322/Length.lean
section _Consolidated_002

/-!
# Constructing the escape length of an NSS group

The word norm of reciprocal escape times detects the given topology.
The finite power bound also controls conjugation uniformly on compact sets.
This follows the strategy of the Gleason and Yamabe estimates in Tao,
*Hilbert's Fifth Problem and Related Topics*, §1.5.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0322

open Function Topology Set Filter

open scoped Pointwise

variable {G : Type} [Group G]

/-- Subadditivity bounds the length of every power. -/
theorem length_pow {f : G → ℝ} (h1 : f 1 = 0) (hm : ∀ x y, f (x * y) ≤ f x + f y)
    (x : G) (n : ℕ) : f (x ^ n) ≤ n * f x := by
  induction n with
  | zero => simp only [pow_zero, h1, CharP.cast_eq_zero, zero_mul, Std.le_refl]
  | succ n ih =>
    rw [pow_succ]
    apply (hm _ _).trans
    push_cast
    linarith

namespace NssLength

variable {U : Set G}

private noncomputable def len (U : Set G) : G → ℝ := wordNorm (price U)

private theorem len_upper (hU : 1 ∈ U) (x : G) (n : ℕ) (h : ∀ j ≤ n, x ^ j ∈ U) :
    len U x ≤ 1 / ((n : ℝ) + 1) :=
  (wordNorm_le (nonneg hU) x).trans (le x n h)

variable [TopologicalSpace G] [IsTopologicalGroup G]

private theorem len_continuous (hu : U ∈ 𝓝 1) (hs : U⁻¹ = U) : Continuous (len U) := by
  have h := nonneg (mem_of_mem_nhds hu)
  rw [Metric.continuous_iff']
  intro x ε hε
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt hε
  have ht : ∀ᶠ y in 𝓝 x, ∀ i ∈ Iic n, (y * x⁻¹) ^ i ∈ U := by
    apply (eventually_all_finite (finite_Iic n)).mpr
    intro i _
    have hf : Continuous (fun y ↦ (y * x⁻¹) ^ i) :=
      (continuous_id.mul continuous_const).pow i
    exact hf.continuousAt (by simpa only [mul_inv_cancel, one_pow])
  filter_upwards [ht] with y hy
  have hb : len U (y * x⁻¹) < ε :=
    (len_upper (mem_of_mem_nhds hu) _ n hy).trans_lt hn
  have hxy : len U y ≤ len U (y * x⁻¹) + len U x := by
    simpa only [len, inv_mul_cancel_right] using wordNorm_mul h (y * x⁻¹) x
  have hyx : len U x ≤ len U (y * x⁻¹) + len U y := by
    have he := wordNorm_mul h (y * x⁻¹)⁻¹ y
    rw [wordNorm_inv h (inv hs)] at he
    simpa only [len, ge_iff_le, mul_inv_rev, inv_inv, inv_mul_cancel_right] using he
  rw [Real.dist_eq, abs_sub_lt_iff]
  constructor <;> linarith

private def Small (U : Set G) : Prop :=
  ∀ V ∈ 𝓝 (1 : G), ∃ r : ℝ, 0 < r ∧ ∀ x, len U x < r → x ∈ V

private theorem len_small [T2Space G] [LocallyCompactSpace G] (hw : Weighted G)
    (hu : U ∈ 𝓝 1) (hs : U⁻¹ = U) (hd : Detect U) : Small U := by
  obtain ⟨W, hn, hc, hi, ht⟩ := exists_compact_power_subset 5 hu
  have hW : W ⊆ U := by
    have := Set.pow_subset_pow_right (mem_of_mem_nhds hn) (by decide : 1 ≤ 5)
    rw [pow_one] at this
    exact this.trans ht
  have h1 := mem_of_mem_nhds hu
  obtain ⟨r, hr, hb⟩ := barrier hw h1 hs hd hn hc hi ht
  intro V hv
  obtain ⟨n, hn', hp⟩ := hd V hv
  refine ⟨r / n, by positivity, fun x hx ↦ hp x fun j hj ↦ hW (hb _ ?_)⟩
  have h := nonneg h1
  apply (length_pow (wordNorm_one h) (wordNorm_mul h) x j).trans_lt
  exact (mul_le_mul_of_nonneg_right (by exact_mod_cast hj : (j : ℝ) ≤ n)
    (wordNorm_nonneg h _)).trans_lt ((lt_div_iff₀' (by positivity : 0 < (n : ℝ))).mp hx)

omit [IsTopologicalGroup G] in
private theorem len_pos [T2Space G] (h : Small U) (x : G) (hx : x ≠ 1) : 0 < len U x := by
  obtain ⟨_, hr, hb⟩ := h {x}ᶜ (isClosed_singleton.isOpen_compl.mem_nhds (Ne.symm hx))
  exact hr.trans_le (le_of_not_gt fun he ↦ hb x he rfl)

private theorem len_conj [T2Space G] (hu : U ∈ 𝓝 1) (h : Small U)
    (K : Set G) (hk : IsCompact K) :
    ∃ C : ℝ, 0 < C ∧ ∀ g ∈ K, ∀ x, len U (g * x * g⁻¹) ≤ C * len U x := by
  let F (p : G × G) := p.1 * p.2 * p.1⁻¹
  have hf : Continuous F := (continuous_fst.mul continuous_snd).mul continuous_fst.inv
  have he : K ×ˢ ({1} : Set G) ⊆ F ⁻¹' interior U := by
    rintro ⟨g, x⟩ ⟨_, hx⟩
    change x = 1 at hx
    subst x
    simpa [F] using mem_interior_iff_mem_nhds.mpr hu
  obtain ⟨A, B, _, ho, ha, hb, ht⟩ :=
    generalized_tube_lemma hk isCompact_singleton (isOpen_interior.preimage hf) he
  obtain ⟨r, hr, hl⟩ := h B (ho.mem_nhds (hb rfl))
  refine ⟨2 / r, by positivity, fun g hg x ↦ ?_⟩
  by_cases hx : x = 1
  · subst x
    simp only [len, mul_one, mul_inv_cancel, wordNorm_one (nonneg (mem_of_mem_nhds hu)), mul_zero,
        Std.le_refl]
  have hx' := len_pos h x hx
  let n := ⌊(r / 2) / len U x⌋₊
  have hun : (n : ℝ) * len U x ≤ r / 2 :=
    (le_div_iff₀ hx').mp (Nat.floor_le (by positivity))
  apply (len_upper (mem_of_mem_nhds hu) _ n ?_).trans
  · have hm := (div_lt_iff₀ hx').mp (Nat.lt_floor_add_one ((r / 2) / len U x))
    rw [div_mul_eq_mul_div, div_le_div_iff₀ (by positivity) hr]
    change r / 2 < ((n : ℝ) + 1) * len U x at hm
    linarith
  · intro j hj
    rw [conj_pow]
    have h1 := nonneg (mem_of_mem_nhds hu)
    have hy : len U (x ^ j) < r := by
      apply (length_pow (wordNorm_one h1) (wordNorm_mul h1) x j).trans_lt
      exact (mul_le_mul_of_nonneg_right (by exact_mod_cast hj : (j : ℝ) ≤ n)
        hx'.le).trans_lt (hun.trans_lt (by linarith))
    exact interior_subset (show g * x ^ j * g⁻¹ ∈ interior U from
      ht (show (g, x ^ j) ∈ A ×ˢ B from ⟨ha hg, hl _ hy⟩))

end NssLength

open NssLength in
/-- The weighted trapping estimate gives a bounded escape length on an NSS group. -/
theorem exists_length [TopologicalSpace G] [IsTopologicalGroup G] [T2Space G]
    [LocallyCompactSpace G] (hw : Weighted G) (h : RecentProgress3Part1.IsNssGroup G) :
    Nonempty (EscapeLength G) := by
  obtain ⟨U, hu, hs, hd⟩ := exists_detect h
  have h1 := mem_of_mem_nhds hu
  have hh := nonneg h1
  have ht := len_small hw hu hs hd
  refine ⟨⟨len U, wordNorm_nonneg hh, ?_, wordNorm_one hh, len_pos ht,
    wordNorm_inv hh (inv hs), wordNorm_mul hh, len_continuous hu hs, ht, ⟨U, hu, ?_⟩,
    len_conj hu ht⟩⟩
  · intro x
    simpa using len_upper h1 x 0 (by simpa)
  · intro x n hn
    apply (mul_le_mul_of_nonneg_left (len_upper h1 x n hn) (Nat.cast_nonneg _)).trans
    rw [← mul_div_assoc, div_le_iff₀ (by positivity)]
    linarith

end TopologyByExample.OpenProblems.Solutions.TbeOp0322

end
end _Consolidated_002

-- Source: TbeOp0322/TestFunctions.lean
section _Consolidated_003

/-!
# Tests for the first-order behavior of products

Escape of powers and telescoping detect each element by a matrix coefficient of the regular
representation. Both vectors in the coefficient are Lipschitz for the length, so its defect
from additivity is bounded by a constant times the product of the lengths. Comparing two
orders of multiplication gives the commutator estimate of Gleason. See also Tao,
*Hilbert's Fifth Problem and Related Topics*, section 1.5.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0322

open Function Topology Set Filter

open MeasureTheory
open scoped Pointwise ComplexInnerProductSpace

variable {G : Type} [Group G] [TopologicalSpace G]

/-- The first-order test functions imply local quadratic control of commutators. -/
theorem commBound_of_tests (L : EscapeLength G) (ht : HasTests L) : CommBound L := by
  obtain ⟨C, c, hC, hc, hs⟩ := ht
  refine ⟨4 * C / c, c / (4 * C), by positivity, by positivity, fun x y hx hy => ?_⟩
  let g := x * y * x⁻¹ * y⁻¹
  obtain ⟨f, he, -, hf⟩ := hs g
  have hxy : ‖f (x * y) - f (y * x)‖ ≤ 2 * C * L x * L y := by
    have h := norm_sub_le (f (x * y) - f x - f y) (f (y * x) - f y - f x)
    rw [show f (x * y) - f x - f y - (f (y * x) - f y - f x) =
      f (x * y) - f (y * x) by abel] at h
    linarith only [h, hf x y, hf y x]
  have hsm : C * L (y * x) ≤ c / 2 := by
    rw [lt_div_iff₀ (by positivity)] at hx hy
    linarith only [hx, hy, mul_le_mul_of_nonneg_left (L.mul y x) hC.le]
  have hdef : ‖(f (x * y) - f (y * x)) - f g‖ ≤ C * L g * L (y * x) := by
    have hh := hf g (y * x)
    rw [show g * (y * x) = x * y by simp [g, mul_assoc], sub_right_comm] at hh
    exact hh
  have hh := norm_le_norm_sub_add (f g) (f (x * y) - f (y * x))
  rw [norm_sub_rev] at hh
  change L g ≤ _
  rw [div_mul_eq_mul_div, div_mul_eq_mul_div, le_div_iff₀ hc]
  linarith only [hh, he, hxy, hdef, mul_le_mul_of_nonneg_left hsm (L.nonneg g)]

private theorem detect (L : EscapeLength G) {U : Set G} (hU : 1 ∈ U)
    (he : ∀ x (n : ℕ), (∀ j ≤ n, x ^ j ∈ U) → n * L x ≤ 1)
    (f : G → ℂ) (hf : ∀ z ∉ U, f z = 0) (x : G) :
    ∃ w ∈ U, ‖f 1‖ / 2 * L x ≤ ‖f (w * x) - f w‖ := by
  classical
  by_cases hx : x = 1
  · subst x
    exact ⟨1, hU, by simp only [L.one, mul_zero, mul_one, sub_self, norm_zero, Std.le_refl]⟩
  have hex : ∃ n : ℕ, x ^ n ∉ U := by
    by_contra! h
    obtain ⟨n, hn⟩ := exists_nat_gt (1 / L x)
    exact ((div_lt_iff₀ (L.pos _ hx)).mp hn).not_ge (he x n fun j _ => h j)
  let n := Nat.find hex
  have hn : x ^ n ∉ U := Nat.find_spec hex
  have hn' : n ≠ 0 := fun h => hn (by simpa only [h, pow_zero] using hU)
  have hprev (j : ℕ) (hj : j < n) : x ^ j ∈ U := not_not.mp (Nat.find_min hex hj)
  have hlen : (n : ℝ) * L x ≤ 2 := by
    have hb := he x (n - 1) (fun j hj => hprev j (by omega))
    rw [Nat.cast_sub (by omega), Nat.cast_one] at hb
    linarith [L.le_one x]
  by_contra! h
  have hstep (i : ℕ) (hi : i ∈ Finset.range n) :
      ‖f (x ^ (i + 1)) - f (x ^ i)‖ < ‖f 1‖ / 2 * L x := by
    rw [pow_succ]
    exact h _ (hprev i (Finset.mem_range.mp hi))
  have ht := (norm_sum_le _ _).trans_lt (Finset.sum_lt_sum_of_nonempty
    (show (Finset.range n).Nonempty from ⟨0, Finset.mem_range.mpr (Nat.pos_of_ne_zero hn')⟩) hstep)
  rw [Finset.sum_range_sub (fun i => f (x ^ i)), hf _ hn, pow_zero, zero_sub, norm_neg,
    Finset.sum_const, Finset.card_range, nsmul_eq_mul] at ht
  linarith only [ht, mul_le_mul_of_nonneg_right hlen (norm_nonneg (f 1))]

variable [IsTopologicalGroup G]

private theorem tests_from_vector [MeasurableSpace G] [BorelSpace G]
    {μ : Measure G} [μ.IsHaarMeasure] (L : EscapeLength G) {U : Set G} (hU : 1 ∈ U)
    (hk : IsCompact U) (he : ∀ x (n : ℕ), (∀ j ≤ n, x ^ j ∈ U) → n * L x ≤ 1)
    (v : Lp ℂ 2 μ) (hv : v ≠ 0) (hout : ∀ x ∉ U, ⟪translation μ x v, v⟫ = 0)
    {B : ℝ} (hB : 0 < B) (hb : ∀ g, ‖translation μ g v - v‖ ≤ B * L g) :
    HasTests L := by
  obtain ⟨D, hD, hd⟩ := L.conj U hk
  have hc : 0 < ‖⟪v, v⟫‖ := norm_pos_iff.mpr (inner_self_ne_zero.mpr hv)
  let C := max (B * ‖v‖) (B * B * D)
  refine ⟨C, ‖⟪v, v⟫‖ / 2, by unfold C; positivity, by positivity, fun x => ?_⟩
  let φ := fun g => ⟪translation μ g v, v⟫
  obtain ⟨w, hw, hx⟩ := detect L hU he φ hout x
  let η := translation μ w⁻¹ v
  let f := fun g => ⟪translation μ g v - v, η⟫
  have hg (a : G) : φ (w * a) - φ w = f a := by
    unfold φ f η
    rw [map_mul, mul_apply_eq_comp, ← inner_sub_left, ← map_sub, translation_inner]
  have hη (g : G) : ‖translation μ g⁻¹ η - η‖ ≤ B * (D * L g) := by
    have heq : translation μ g⁻¹ η - η =
        translation μ w⁻¹ (translation μ (w * g⁻¹ * w⁻¹) v - v) := by
      unfold η
      rw [map_sub, ← mul_apply_eq_comp, ← map_mul, ← mul_apply_eq_comp, ← map_mul]
      simp only [map_mul, mul_apply_eq_comp, mul_assoc, inv_mul_cancel_left]
    rw [heq, translation_norm]
    exact (hb _).trans (mul_le_mul_of_nonneg_left (by simpa only [L.inv] using hd w hw g⁻¹) hB.le)
  refine ⟨f, ?_, ?_, ?_⟩
  · rw [hg] at hx
    simpa [show φ 1 = ⟪v, v⟫ by simp [φ]] using hx
  · intro y
    have hn : ‖η‖ = ‖v‖ := translation_norm _ _ _
    refine (norm_inner_le_norm _ _).trans ?_
    rw [hn]
    exact (mul_le_mul_of_nonneg_right (hb y) (norm_nonneg _)).trans
      (by rw [mul_right_comm]; exact mul_le_mul_of_nonneg_right (le_max_left _ _) (L.nonneg _))
  · intro y z
    have hf : f (y * z) - f y - f z =
        ⟪translation μ z v - v, translation μ y⁻¹ η - η⟫ := by
      unfold f
      rw [map_mul, mul_apply_eq_comp, ← inner_sub_left, sub_sub_sub_cancel_right,
        ← map_sub, translation_inner, inner_sub_right]
    rw [hf]
    refine (norm_inner_le_norm _ _).trans ((mul_le_mul (hb z) (hη y)
      (norm_nonneg _) (mul_nonneg hB.le (L.nonneg _))).trans ?_)
    calc
      _ = B * B * D * L y * L z := by ring
      _ ≤ _ := mul_le_mul_of_nonneg_right
        (mul_le_mul_of_nonneg_right (le_max_right _ _) (L.nonneg _)) (L.nonneg _)

/-- A length controlling the escape of powers admits approximately additive functions
detecting any specified element. -/
theorem hasTests [T2Space G] [LocallyCompactSpace G] (L : EscapeLength G) :
    HasTests L := by
  obtain ⟨W, hW, hesc⟩ := L.escape
  obtain ⟨S, hS, h₄⟩ := exists_nhds_one_split4 hW
  obtain ⟨V, hVS, hVo, hV⟩ := mem_nhds_iff.mp hS
  obtain ⟨K, hK, h1, hKV⟩ := exists_compact_subset hVo hV
  let U := K ∩ K⁻¹
  have hc : IsCompact U := hK.inter hK.inv
  have hn : U ∈ 𝓝 (1 : G) :=
    inter_mem (mem_interior_iff_mem_nhds.mp h1)
      (inv_mem_nhds_one _ (mem_interior_iff_mem_nhds.mp h1))
  have hs : U⁻¹ = U := by ext; simp only [inter_inv, inv_inv, mem_inter_iff, Set.mem_inv, and_comm,
      U]
  have hsub : U ^ 4 ⊆ W := by
    have h : U ⊆ S := inter_subset_left.trans (hKV.trans hVS)
    rw [pow_succ, pow_succ, sq]
    rintro _ ⟨_, ⟨_, ⟨a, ha, b, hb, rfl⟩, c, hh, rfl⟩, d, hd, rfl⟩
    exact h₄ (h ha) (h hb) (h hh) (h hd)
  obtain ⟨r, hr, hsmall⟩ := L.small U hn
  let : MeasurableSpace G := borel G
  have : BorelSpace G := ⟨rfl⟩
  let μ : Measure G := Measure.haar
  obtain ⟨η, C, hη, hC, ht⟩ := exists_test_vectors μ hc hn hs
  have hcut : CutLength U (fun x => L x / r) := by
    refine ⟨fun x => div_nonneg (L.nonneg _) hr.le, by simp [L.one], fun x => by simp [L.inv],
      fun x y => ?_, fun x hx => hsmall x ((div_lt_one hr).mp hx)⟩
    rw [← add_div]
    exact div_le_div_of_nonneg_right (L.mul x y) hr.le
  obtain ⟨v, -, he, hb, hout⟩ := ht _ hcut
  have hv : v ≠ 0 := by
    intro h
    rw [h, inner_zero_left] at he
    exact hη (inner_self_eq_zero.mp he.symm)
  refine tests_from_vector L (one_mem_pow (mem_of_mem_nhds hn)) (compact_set_pow hc 4)
    (fun x n h => hesc x n fun j hj => hsub (h _ hj)) v hv (fun x hx => (hout x hx).2)
    (div_pos hC hr) fun g => ?_
  exact (hb g).trans_eq (by ring)

end TopologyByExample.OpenProblems.Solutions.TbeOp0322

end
end _Consolidated_003

-- Source: TbeOp0322/Weighted.lean
section _Consolidated_004

/-!
# A weighted finite trapping estimate

We combine finite trapping and the argument for the escape length from Tao,
*Hilbert's Fifth Problem and Related Topics*, section 1.5. In place of differentiating
convolutions we compare matrix coefficients of translates of a test vector in Haar `L²`.
For each letter of a word use about the reciprocal of its cost as the number of powers
in the comparison.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0322

open Function Topology Set Filter

open MeasureTheory
open scoped Pointwise ComplexInnerProductSpace

private theorem average_step {f : ℕ → ℂ} {n : ℕ}
    {A B : ℝ} (he : ‖f n - f 0‖ ≤ A)
    (hs : ∀ i < n, ‖(f 1 - f 0) - (f (i + 1) - f i)‖ ≤ B) :
    n * ‖f 1 - f 0‖ ≤ A + n * B := by
  have h := norm_sum_le_of_le (Finset.range n) (n := fun _ => B)
    (fun i hi => hs i (Finset.mem_range.mp hi))
  rw [Finset.sum_sub_distrib, Finset.sum_range_sub, Finset.sum_const, Finset.sum_const,
    Finset.card_range, nsmul_eq_mul, nsmul_eq_mul] at h
  have h' := norm_le_norm_sub_add ((n : ℂ) * (f 1 - f 0)) (f n - f 0)
  rw [norm_mul, Complex.norm_natCast] at h'
  linarith

section Estimate

variable {G : Type} [Group G] [TopologicalSpace G] [IsTopologicalGroup G]
    [MeasurableSpace G] [BorelSpace G] {μ : Measure G} [μ.IsHaarMeasure]

private theorem small_powers {C c δ : ℝ} (hc : 0 < c) (hδ : 0 < δ)
    (g : G) (v w : Lp ℂ 2 μ) (hv : ‖v‖ ≤ C) (hg : ‖translation μ g v - v‖ ≤ C * c)
    (hw : ∀ j ≤ ⌈c⁻¹⌉₊, ‖translation μ (g ^ j)⁻¹ w - w‖ ≤ δ) :
    ‖⟪translation μ g v - v, w⟫‖ ≤ 2 * C * δ * c := by
  let n := ⌈c⁻¹⌉₊
  have hn : 1 ≤ (n : ℝ) * c := (inv_le_iff_one_le_mul₀ hc).mp (Nat.le_ceil _)
  have hp : 0 < n := Nat.ceil_pos.mpr (inv_pos.mpr hc)
  let f := fun i : ℕ => ⟪translation μ (g ^ i) v, w⟫
  have h0 : f 0 = ⟪v, w⟫ := by simp only [map_pow, pow_zero, ContinuousLinearMap.toLinearMap_one,
      LinearMap.IsSymmetric.one, LinearMap.IsSymmetric.apply_clm, one_apply_eq_self, f]
  have h1 : f 1 - f 0 = ⟪translation μ g v - v, w⟫ := by
    rw [inner_sub_left, h0]
    simp only [map_pow, pow_one, f]
  have he : ‖f n - f 0‖ ≤ C * δ := by
    rw [h0, show f n = _ from translation_inner μ (g ^ n) v w, ← inner_sub_right]
    exact (norm_inner_le_norm _ _).trans
      (mul_le_mul hv (hw n le_rfl) (norm_nonneg _) ((norm_nonneg _).trans hv))
  have hs (i : ℕ) (hi : i < n) : ‖(f 1 - f 0) - (f (i + 1) - f i)‖ ≤ C * c * δ := by
    have ht : f (i + 1) - f i =
        ⟪translation μ g v - v, translation μ (g ^ i)⁻¹ w⟫ := by
      rw [← translation_inner, map_sub, inner_sub_left, ← mul_apply_eq_comp, ← map_mul,
        ← pow_succ]
    rw [h1, ht, ← inner_sub_right]
    refine (norm_inner_le_norm _ _).trans (mul_le_mul hg ?_ (norm_nonneg _)
      ((norm_nonneg _).trans hg))
    rw [norm_sub_rev]
    exact hw i hi.le
  have h := average_step he hs
  rw [h1] at h
  apply le_of_mul_le_mul_left _ (by exact_mod_cast hp : (0 : ℝ) < n)
  have hC : 0 ≤ C := (norm_nonneg _).trans hv
  nlinarith only [h, mul_le_mul_of_nonneg_left hn (mul_nonneg hC hδ.le)]

private theorem uniform [LocallyCompactSpace G] [μ.InnerRegularCompactLTTop]
    {K : Set G} (hK : IsCompact K) (η : Lp ℂ 2 μ) {δ : ℝ} (hδ : 0 < δ) :
    ∃ V ∈ 𝓝 (1 : G), ∀ a ∈ V, ∀ b ∈ K,
      ‖translation μ a⁻¹ (translation μ b⁻¹ η) - translation μ b⁻¹ η‖ ≤ δ := by
  have hc : Continuous fun p : G × G =>
      ‖translation μ (p.1⁻¹ * p.2⁻¹) η - translation μ p.2⁻¹ η‖ :=
    (((continuous_translation μ η).comp (continuous_fst.inv.mul continuous_snd.inv)).sub
      ((continuous_translation μ η).comp continuous_snd.inv)).norm
  obtain ⟨V, W, hV, -, h1, hW, h⟩ := generalized_tube_lemma
    (isCompact_singleton (x := (1 : G))) hK (isOpen_lt hc continuous_const (g := fun _ => δ))
    (by
      rintro ⟨x, y⟩ ⟨hx, -⟩
      change ‖translation μ (x⁻¹ * y⁻¹) η - translation μ y⁻¹ η‖ < δ
      rwa [show x = 1 from hx, inv_one, one_mul, sub_self, norm_zero])
  refine ⟨V, hV.mem_nhds (h1 (mem_singleton 1)), fun a ha b hb => ?_⟩
  rw [← mul_apply_eq_comp, ← map_mul]
  have hv := h (mk_mem_prod ha (hW hb))
  change ‖translation μ (a⁻¹ * b⁻¹) η - translation μ b⁻¹ η‖ < δ at hv
  exact hv.le

omit [TopologicalSpace G] [IsTopologicalGroup G] [MeasurableSpace G] [BorelSpace G] in
private theorem word_estimate {U : Set G} (hU : 1 ∈ U) (f : G → ℂ)
    {B : ℝ} (hB : 0 ≤ B) (m : ℕ) (hm : B * m < ‖f 1‖)
    (hout : ∀ x ∉ U ^ 4, f x = 0) (c : G → ℝ) (hc : ∀ x, 0 < c x)
    (hstep : ∀ b ∈ U ^ 4, ∀ g, c g ≤ m → ‖f (b * g) - f b‖ ≤ B * c g)
    (l : List G) (hl : (l.map c).sum ≤ m) : l.prod ∈ U ^ 5 := by
  have h : ‖f l.prod - f 1‖ ≤ B * (l.map c).sum ∧ l.prod ∈ U ^ 4 := by
    induction l using List.reverseRecOn with
    | nil => simp only [List.prod_nil, sub_self, norm_zero, List.map_nil, List.sum_nil, mul_zero,
        Std.le_refl, one_mem_pow hU, and_self]
    | append_singleton l g ih =>
      simp only [List.map_append, List.map_singleton, List.sum_append, List.sum_singleton,
        List.prod_append, List.prod_singleton] at hl ⊢
      have h0 : 0 ≤ (l.map c).sum := List.sum_nonneg (by
        intro r hr
        obtain ⟨u, -, rfl⟩ := List.mem_map.mp hr
        exact (hc u).le)
      obtain ⟨h1, h2⟩ := ih (by linarith [hc g])
      have h3 := hstep _ h2 g (by linarith)
      have h4 : ‖f (l.prod * g) - f 1‖ ≤ B * ((l.map c).sum + c g) := by
        rw [← sub_add_sub_cancel (f (l.prod * g)) (f l.prod) (f 1), mul_add, add_comm]
        exact (norm_add_le _ _).trans (add_le_add h1 h3)
      refine ⟨h4, ?_⟩
      by_contra h5
      rw [hout _ h5, zero_sub, norm_neg] at h4
      exact hm.not_ge (h4.trans (mul_le_mul_of_nonneg_left hl hB))
  exact pow_subset_pow_right hU (by decide : 4 ≤ 5) h.2

private theorem small_step {K V : Set G} {η v : Lp ℂ 2 μ} {δ C : ℝ} (hδ : 0 < δ)
    (hV : ∀ a ∈ V, ∀ b ∈ K, ‖translation μ a⁻¹ (translation μ b⁻¹ η)
      - translation μ b⁻¹ η‖ ≤ δ) (hv : ‖v‖ ≤ C)
    {m : ℕ} {c : G → ℝ} (hc : ∀ x, 0 < c x)
    (hp : ∀ x (j : ℕ), (j : ℝ) * c x ≤ (↑(m + 1 : ℕ) : ℝ) → x ^ j ∈ V)
    (hg : ∀ x, ‖translation μ x v - v‖ ≤ C * c x)
    (b : G) (hb : b ∈ K) (g : G) (h : c g ≤ m) :
    ‖⟪translation μ (b * g) v, η⟫ - ⟪translation μ b v, η⟫‖ ≤ 2 * C * δ * c g := by
  rw [← inner_sub_left, map_mul, mul_apply_eq_comp, ← map_sub, translation_inner]
  refine small_powers (hc g) hδ g v (translation μ b⁻¹ η) hv (hg g) fun j hj =>
    hV _ (hp _ _ ?_) _ hb
  have hj' : (j : ℝ) ≤ (c g)⁻¹ + 1 :=
    (Nat.cast_le.mpr hj).trans (Nat.ceil_lt_add_one (inv_nonneg.mpr (hc g).le)).le
  have hmul := mul_le_mul_of_nonneg_right hj' (hc g).le
  rw [add_mul, inv_mul_cancel₀ (hc g).ne', one_mul] at hmul
  push_cast
  linarith

end Estimate

/-- Uniformly small powers force weighted products to stay in a fixed compact set. -/
theorem weighted {G : Type} [Group G] [TopologicalSpace G] [IsTopologicalGroup G]
    [LocallyCompactSpace G] [T2Space G] : Weighted G := by
  let : MeasurableSpace G := borel G
  have : BorelSpace G := ⟨rfl⟩
  let μ : Measure G := Measure.haar
  intro U hU hn hs m hm
  obtain ⟨η, C, hη, hC, ht⟩ := exists_test_vectors μ hU hn hs
  have hpos : 0 < ‖⟪η, η⟫‖ := norm_pos_iff.mpr (inner_self_ne_zero.mpr hη)
  let δ := ‖⟪η, η⟫‖ / (4 * C * m)
  have hδ : 0 < δ := div_pos hpos (by positivity)
  have hd : 2 * C * δ * m < ‖⟪η, η⟫‖ := by
    have h : δ * (4 * C * m) = ‖⟪η, η⟫‖ :=
      div_mul_cancel₀ _ (by positivity : 4 * C * (m : ℝ) ≠ 0)
    linarith
  obtain ⟨V, hV, hw⟩ := uniform (compact_set_pow hU 4) η hδ
  refine ⟨m + 1, V, Nat.succ_pos _, hV, fun c hc hi hl hp => ?_⟩
  have h : ∀ x, 0 ≤ c x := fun x => (hc x).le
  have hcut : CutLength U (wordNorm c) := by
    refine ⟨wordNorm_nonneg h, wordNorm_one h, wordNorm_inv h hi, wordNorm_mul h, ?_⟩
    intro x hx
    obtain ⟨l, rfl, hh⟩ := exists_list_of_wordNorm_lt hx
    exact hl l hh
  obtain ⟨v, hv, he, hg, hout⟩ := ht _ hcut
  let f := fun x => ⟪translation μ x v, η⟫
  have he' : f 1 = ⟪η, η⟫ := by simpa [f] using he
  have hg' (x : G) : ‖translation μ x v - v‖ ≤ C * c x :=
    (hg x).trans (mul_le_mul_of_nonneg_left (wordNorm_le h x) hC.le)
  exact word_estimate (mem_of_mem_nhds hn) f (by positivity : 0 ≤ 2 * C * δ)
    m (by rw [he']; exact hd) (fun x hx => (hout x hx).1) c hc
    (small_step hδ hw hv hc hp hg')

end TopologyByExample.OpenProblems.Solutions.TbeOp0322

end
end _Consolidated_004

-- Source: TbeOp0322/Trapping.lean
section _Consolidated_005

/-!
# Small compact normal kernels with NSS quotient

We combine the weighted escape estimate with compact group separation.
The trapping argument follows Tao, *Hilbert's Fifth Problem and Related
Topics*, §1.5, Propositions 1.5.12–1.5.14. The joint subgroup bound
provides a compact ambient subgroup. Further shrinking gives a compact
kernel with open normalizer. In a connected group this kernel is normal.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Topology TopologicalSpace Function Filter
open scoped Pointwise

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0322

namespace Trapping

variable {G : Type} [Group G] [TopologicalSpace G] [IsTopologicalGroup G]

private theorem normal_of_trap [ConnectedSpace G] {N : Subgroup G} {L : Set G}
    (hn : (N : Set G) ⊆ interior L) (hs : L⁻¹ = L)
    (h : ∀ K : Subgroup G, (K : Set G) ⊆ L ^ 5 → K ≤ N) : N.Normal := by
  have h₁ : (1 : G) ∈ L := interior_subset (hn N.one_mem)
  have hInv (g : G) (hg : g ∈ L) : g⁻¹ ∈ L := mem_inv.mp (hs.symm ▸ hg)
  have hconj (g : G) (hg : g ∈ L) (x : G) (hx : x ∈ N) : g * x * g⁻¹ ∈ N := by
    let K := N.map (MulAut.conj g).toMonoidHom
    have hk : (K : Set G) ⊆ L ^ 5 := by
      rintro _ ⟨y, hy, rfl⟩
      apply pow_subset_pow_right h₁ (by decide : 3 ≤ 5)
      rw [show (3 : ℕ) = 2 + 1 from rfl, pow_succ, sq]
      exact mul_mem_mul (mul_mem_mul hg (interior_subset (hn hy))) (hInv g hg)
    exact h K hk (show g * x * g⁻¹ ∈ K from ⟨x, hx, rfl⟩)
  let R := Subgroup.normalizer (N : Set G)
  have hr : L ⊆ (R : Set G) := by
    intro g hg
    apply Subgroup.mem_normalizer_iff.mpr
    refine fun x => ⟨hconj g hg x, fun hx => ?_⟩
    simpa only [inv_inv, mul_assoc, inv_mul_cancel, mul_one, inv_mul_cancel_left]
      using hconj g⁻¹ (hInv g hg) _ hx
  have ho := R.isOpen_of_mem_nhds
    (mem_of_superset (mem_interior_iff_mem_nhds.mp (hn N.one_mem)) hr)
  have hc : IsClopen (R : Set G) := ⟨R.isClosed_of_isOpen ho, ho⟩
  exact Subgroup.normalizer_eq_top_iff.mp
    (Subgroup.coe_eq_univ.mp (hc.eq_univ ⟨1, R.one_mem⟩))

private theorem nss_of_trap {N : Subgroup G} [N.Normal] {L : Set G}
    (hn : (N : Set G) ⊆ interior L)
    (h : ∀ K : Subgroup G, (K : Set G) ⊆ L ^ 5 → K ≤ N) :
    RecentProgress3Part1.IsNssGroup (G ⧸ N) := by
  let p := QuotientGroup.mk' N
  have h₁ : (1 : G) ∈ interior L := hn N.one_mem
  refine ⟨p '' interior L, QuotientGroup.isOpenMap_coe _ isOpen_interior,
    ⟨1, h₁, map_one p⟩, ?_⟩
  intro K hK
  have hs : (K.comap p : Set G) ⊆ L ^ 5 := by
    intro x hx
    obtain ⟨y, hy, he⟩ := hK (Subgroup.mem_comap.mp hx)
    have he' : y⁻¹ * x ∈ N := QuotientGroup.eq.mp he
    apply pow_subset_pow_right (interior_subset h₁) (by decide : 2 ≤ 5)
    rw [sq]
    exact mem_mul.mpr ⟨y, interior_subset hy, y⁻¹ * x, interior_subset (hn he'),
      mul_inv_cancel_left _ _⟩
  have he : K = ⊥ := by
    apply K.eq_bot_iff_forall.mpr
    intro z hz
    obtain ⟨x, rfl⟩ := QuotientGroup.mk'_surjective N z
    exact (QuotientGroup.eq_one_iff x).mpr
      (h _ hs (Subgroup.mem_comap.mpr hz))
  rw [he, Subgroup.coe_bot]

/-- The subgroup generated by all sufficiently small subgroups has compact
closure inside any prescribed identity neighbourhood. -/
theorem compact_hull [T2Space G] [LocallyCompactSpace G] (hw : Weighted G)
    {U : Set G} (hu : U ∈ 𝓝 (1 : G)) :
    ∃ V ∈ 𝓝 (1 : G), ∃ H : Subgroup G, IsCompact (H : Set G) ∧
      (H : Set G) ⊆ U ∧ pieces V ⊆ (H : Set G) := by
  obtain ⟨O, ho, hO, h₁⟩ := mem_nhds_iff.mp hu
  obtain ⟨L, hc, hL, hs, h₅⟩ := compact_neighbourhood
    (N := (⊥ : Subgroup G)) (by simp) hO (by simpa using h₁)
  have he := hL (⊥ : Subgroup G).one_mem
  obtain ⟨V, hv, h⟩ := trapping_symmetric (@compact_detector) hw hc
    (mem_interior_iff_mem_nhds.mp he) hs
  let H := (words V).topologicalClosure
  have hh : (H : Set G) ⊆ L := closure_minimal h hc.isClosed
  refine ⟨V, hv, H, hc.of_isClosed_subset (words V).isClosed_topologicalClosure hh,
    hh.trans ((subset_pow (interior_subset he) (by decide : 5 ≠ 0)).trans (h₅.trans ho)), ?_⟩
  exact (pieces_subset_words V).trans (words V).le_topologicalClosure

end Trapping

open Trapping

/-- Every identity neighbourhood in a connected locally compact Hausdorff group
contains a compact normal subgroup with NSS quotient, given the weighted estimate. -/
theorem exists_nss_kernel {G : Type} [Group G] [TopologicalSpace G] [IsTopologicalGroup G]
    [T2Space G] [LocallyCompactSpace G] [ConnectedSpace G] (hw : Weighted G)
    (U : Set G) (hU : U ∈ 𝓝 (1 : G)) :
    ∃ N : Subgroup G, ∃ _ : N.Normal, IsCompact (N : Set G) ∧ (N : Set G) ⊆ U ∧
      RecentProgress3Part1.IsNssGroup (G ⧸ N) := by
  obtain ⟨V, hv, H, hH, hhu, hhv⟩ := compact_hull hw hU
  obtain ⟨N, hN, hc, L, _, hn, hs, h₅, hsub⟩ := compact_trap (@compact_detector) hH hv
  have h (K : Subgroup G) (hk : (K : Set G) ⊆ L ^ 5) : K ≤ N :=
    hsub K (fun _ hx => hhv ⟨K, hk.trans h₅, hx⟩) hk
  have hnorm := normal_of_trap hn hs h
  exact ⟨N, hnorm, hc, fun _ hx => hhu (hN hx), nss_of_trap hn h⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp0322

end
end _Consolidated_005

-- Source: TbeOp1090/TodDensityBasic.lean
section _Consolidated_006

/-!
# A theorem of Todorčević on `𝔟 = ℵ₁`: oscillations, colours and chains

Preliminaries for the proof of `TodorcevicLemma` from the jump lemma `JumpProp`:

* `TodDensity.osc f g`: the number of places `m` at which `f` crosses `g` upwards, that is
  `f m ≤ g m` and `g (m + 1) < f (m + 1)`; `TodDensity.cnt f g B` counts those below `B`;
* `TodDensity.colour f g`: a colour read off from the oscillation of `f` over `g`, which decodes
  the integer part of its binary logarithm as a pair `(K, S)` and asks whether the first `K`
  values of `g` form a sequence in `S`;
* `TodDensity.exists_isTodChain`: an unbounded `ω₁`-family of functions gives a chain
  (`IsTodChain`);
* pigeonhole principles for uncountable sets.

## References

* A. Dow and K. P. Hart, *Compact spaces with a ℙ-diagonal*, Indag. Math. 27 (2016) 721–726,
  for the statement, which they attribute to S. Todorčević, *Partition Problems in Topology*,
  Contemp. Math. 84, AMS, 1989, Theorem 1.3. That book was not consulted.
* L. Fontanella and B. Veličković, arXiv:1110.0614, §4, for the oscillation method used here.
  The step from nodes to oscillations is proved here by a different argument (a jump lemma) from
  the one given there.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1090

namespace TodDensity

/-! ## Pigeonhole principles -/

/-- An uncountable set mapped into a countable type has an uncountable fibre, through one of its
points. -/
theorem exists_not_countable_fiber {α β : Type*} [Countable β] {s : Set α} (hs : ¬ s.Countable)
    (f : α → β) : ∃ x ∈ s, ¬ {y ∈ s | f y = f x}.Countable := by
  by_contra h
  push Not at h
  apply hs
  have hsub : s ⊆ ⋃ b : β, {y ∈ s | f y = b} := fun y hy ↦ mem_iUnion.2 ⟨f y, hy, rfl⟩
  refine (countable_iUnion fun b : β ↦ ?_).mono hsub
  rcases eq_empty_or_nonempty {y ∈ s | f y = b} with he | ⟨x, ⟨hx, rfl⟩⟩
  · rw [he]
    exact countable_empty
  · exact h x hx

/-- An uncountable set covered by countably many sets meets one of them in an uncountable set. -/
theorem exists_not_countable_inter {α ι : Type*} [Countable ι] {s : Set α} (hs : ¬ s.Countable)
    (t : ι → Set α) (h : s ⊆ ⋃ i, t i) : ∃ i, ¬ (s ∩ t i).Countable := by
  by_contra h'
  push Not at h'
  refine hs ((countable_iUnion h').mono fun x hx ↦ ?_)
  obtain ⟨i, hi⟩ := mem_iUnion.1 (h hx)
  exact mem_iUnion.2 ⟨i, hx, hi⟩

/-! ## Oscillations -/

/-- `f` crosses `g` upwards between `m` and `m + 1`. -/
def IsUp (f g : ℕ → ℕ) (m : ℕ) : Prop :=
  f m ≤ g m ∧ g (m + 1) < f (m + 1)

instance (f g : ℕ → ℕ) : DecidablePred (IsUp f g) :=
  fun _ ↦ inferInstanceAs (Decidable (_ ∧ _))

/-- The oscillation of `f` over `g`: the number of places where `f` crosses `g` upwards
(`0` if there are infinitely many). -/
def osc (f g : ℕ → ℕ) : ℕ :=
  {m | IsUp f g m}.ncard

/-- The number of places below `B` where `f` crosses `g` upwards. -/
def cnt (f g : ℕ → ℕ) (B : ℕ) : ℕ :=
  ((Finset.range B).filter (IsUp f g)).card

theorem cnt_zero (f g : ℕ → ℕ) : cnt f g 0 = 0 := by
  simp only [cnt, Finset.range_zero, Finset.filter_empty, Finset.card_empty]

theorem cnt_succ (f g : ℕ → ℕ) (B : ℕ) :
    cnt f g (B + 1) = cnt f g B + if IsUp f g B then 1 else 0 := by
  unfold cnt
  rw [Finset.range_add_one, Finset.filter_insert]
  split_ifs with h
  · rw [Finset.card_insert_of_notMem (by simp)]
  · simp only [add_zero]

theorem cnt_succ_of_isUp {f g : ℕ → ℕ} {B : ℕ} (h : IsUp f g B) :
    cnt f g (B + 1) = cnt f g B + 1 := by
  simp only [cnt_succ, h, ↓reduceIte]

/-- With no upward crossing in `[B₀, B)`, the counts below `B₀` and `B` agree. -/
theorem cnt_eq_of_le {f g : ℕ → ℕ} {B₀ B : ℕ} (h : B₀ ≤ B)
    (hno : ∀ m, B₀ ≤ m → m < B → ¬ IsUp f g m) : cnt f g B = cnt f g B₀ := by
  induction B, h using Nat.le_induction with
  | base => rfl
  | succ B hB ih =>
    simp only [cnt_succ, hno B hB (lt_add_one B), ↓reduceIte, add_zero]
    exact ih fun m h1 h2 ↦ hno m h1 (h2.trans (lt_add_one B))

/-- With no upward crossing from `B` on, the oscillation is the count below `B`. -/
theorem osc_eq_cnt {f g : ℕ → ℕ} {B : ℕ} (hno : ∀ m, B ≤ m → ¬ IsUp f g m) :
    osc f g = cnt f g B := by
  unfold osc cnt
  rw [← Set.ncard_coe_finset]
  congr 1
  ext m
  simp only [mem_ofPred_eq, Finset.coe_filter, Finset.mem_range]
  exact ⟨fun h ↦ ⟨lt_of_not_ge fun h' ↦ hno m h' h, h⟩, fun h ↦ h.2⟩

/-- The count below `B` depends only on the values up to `B`. -/
theorem cnt_congr {f f' g g' : ℕ → ℕ} {B : ℕ}
    (hf : ∀ m < B, f m = f' m ∧ f (m + 1) = f' (m + 1))
    (hg : ∀ m < B, g m = g' m ∧ g (m + 1) = g' (m + 1)) : cnt f g B = cnt f' g' B := by
  unfold cnt
  congr 1
  refine Finset.filter_congr fun m hm ↦ ?_
  rw [Finset.mem_range] at hm
  simp only [IsUp, (hf m hm).1, (hf m hm).2, (hg m hm).1, (hg m hm).2]

/-! ## Colours -/

/-- The colour of the pair `(f, g)`: write `⌊log₂ (osc f g)⌋ = ⟪N, t⟫`; if `N` encodes a pair
`(K, S)`, the colour says whether the first `K` values of `g` form a sequence in `S`. -/
def colour (f g : ℕ → ℕ) : Bool :=
  match Encodable.decode (α := ℕ × Finset (List ℕ)) (Nat.unpair (Nat.log 2 (osc f g))).1 with
  | some (K, S) => decide (pre g K ∈ S)
  | none => false

/-- Reading off a colour from an oscillation `b + 2 ^ i` with `b < 2 ^ i`. -/
theorem colour_eq {f g : ℕ → ℕ} {K : ℕ} {S : Finset (List ℕ)} {t b : ℕ}
    (hb : b < 2 ^ Nat.pair (Encodable.encode (K, S)) t)
    (h : osc f g = b + 2 ^ Nat.pair (Encodable.encode (K, S)) t) :
    colour f g = decide (pre g K ∈ S) := by
  set i := Nat.pair (Encodable.encode (K, S)) t
  have hlog : Nat.log 2 (osc f g) = i := by
    rw [h, Nat.log_eq_iff (Or.inr ⟨one_lt_two, by positivity⟩), pow_succ]
    omega
  unfold colour
  rw [hlog]
  simp only [i, Nat.unpair_pair, Encodable.encodek]

/-! ## Chains -/

/-- A family of functions indexed by `ω₁`, unbounded modulo finite sets, gives a chain. -/
theorem exists_isTodChain (F₀ : OmegaOne → ℕ → ℕ)
    (hF₀ : ∀ g : ℕ → ℕ, ∃ α, ¬ F₀ α ≤ᶠ[atTop] g) : ∃ F, IsTodChain F := by
  classical
  let e : OmegaOne → ℕ → OmegaOne := OmegaOne.enumIio
  let step : (α : OmegaOne) → ((β : OmegaOne) → β < α → ℕ → ℕ) → ℕ → ℕ := fun α rec m ↦
    ∑ i ∈ Finset.range (m + 1), (max ((Finset.range (i + 1)).sup fun k ↦
      if h : e α k < α then rec _ h i else 0) (F₀ α i) + 1)
  let F : OmegaOne → ℕ → ℕ := (wellFounded_lt (α := OmegaOne)).fix step
  let c : OmegaOne → ℕ → ℕ := fun α i ↦ max ((Finset.range (i + 1)).sup fun k ↦
      if e α k < α then F (e α k) i else 0) (F₀ α i)
  have hF : ∀ α m, F α m = ∑ i ∈ Finset.range (m + 1), (c α i + 1) := by
    intro α m
    have : F α = step α (fun β _ ↦ F β) := WellFounded.fix_eq _ _ _
    rw [this]
    simp only [step, c, dite_eq_ite]
  have hsucc : ∀ α m, F α (m + 1) = F α m + (c α (m + 1) + 1) := fun α m ↦ by
    rw [hF, hF, Finset.sum_range_succ]
  have hc : ∀ α m, c α m < F α m := fun α m ↦ by
    cases m with
    | zero => simp only [hF, zero_add, Finset.range_one, Finset.sum_singleton,
        lt_add_iff_pos_right, Order.lt_one_iff]
    | succ m => rw [hsucc]; omega
  have hmono : ∀ α, StrictMono (F α) := fun α ↦
    strictMono_nat_of_lt_succ fun m ↦ by rw [hsucc]; omega
  have h₀ : ∀ α m, F₀ α m < F α m := fun α m ↦ (le_max_right _ _).trans_lt (hc α m)
  have hlt : ∀ α β, β < α → ∃ k, ∀ m, k ≤ m → F β m < F α m := by
    intro α β hβ
    obtain ⟨k, hk⟩ := OmegaOne.exists_enumIio_eq hβ
    refine ⟨k, fun m hm ↦ lt_of_le_of_lt ?_ (hc α m)⟩
    refine le_trans ?_ (le_max_left _ _)
    have := Finset.le_sup (f := fun k ↦ if e α k < α then F (e α k) m else 0)
      (Finset.mem_range.2 (Nat.lt_succ_of_le hm))
    simp only [e] at this hk
    simpa only [ge_iff_le, hk, hβ, ↓reduceIte, Nat.succ_eq_add_one] using this
  have hle : ∀ α β, β < α → F β ≤ᶠ[atTop] F α := fun α β hβ ↦ by
    obtain ⟨k, hk⟩ := hlt α β hβ
    exact eventually_atTop.2 ⟨k, fun m hm ↦ (hk m hm).le⟩
  refine ⟨F, ⟨hmono, fun α β h ↦ hle β α h, ?_, ?_⟩⟩
  · intro α β hαβ
    by_contra hne
    rcases lt_or_gt_of_ne hne with h | h
    · obtain ⟨k, hk⟩ := hlt β α h
      exact (hk k le_rfl).ne (congrFun hαβ k)
    · obtain ⟨k, hk⟩ := hlt α β h
      exact (hk k le_rfl).ne (congrFun hαβ k).symm
  · intro U hU g
    obtain ⟨α₀, hα₀⟩ := hF₀ g
    have : ∃ α ∈ U, α₀ ≤ α := by
      by_contra h
      push Not at h
      exact hU ((OmegaOne.countable_Iio α₀).mono fun α hα ↦ h α hα)
    obtain ⟨α, hαU, hα⟩ := this
    refine ⟨α, hαU, fun hg ↦ hα₀ ?_⟩
    have h1 : F α₀ ≤ᶠ[atTop] F α := by
      rcases hα.lt_or_eq with h | rfl
      · exact hle α α₀ h
      · exact EventuallyLE.refl _ _
    have h2 : F₀ α₀ ≤ᶠ[atTop] F α₀ := Eventually.of_forall fun m ↦ (h₀ α₀ m).le
    exact (h2.trans h1).trans hg

end TodDensity

end TopologyByExample.OpenProblems.Solutions.TbeOp1090

end
end _Consolidated_006

-- Source: TbeOp1090/TodJump.lean
section _Consolidated_007

/-!
# A theorem of Todorčević on `𝔟 = ℵ₁`: the jump lemma

We prove `JumpProp`: for an uncountable family of `n`-tuples of functions `ℕ → ℕ` whose first
coordinate is eventually the smallest and whose first coordinates are unbounded modulo finite sets
on every uncountable subfamily, every tuple of finite sequences with uncountably many followers has
a jumpable extension.

The proof is by contradiction. If no extension of `σ` is jumpable, every extension `τ` comes with
a bound `L τ` that only countably many followers of `τ` exceed in every coordinate. Outside this
countable set, a follower of `σ` determines a path of extensions of `σ`, each step revealing one
more value, bounded by `L`, of some coordinate. The paths of length `k` lie in a finite set
depending only on `k`, so the revealed values are bounded by a single function. Counting the
steps, every position beyond the lengths of `σ` is revealed in some coordinate within a bounded
number of steps, which bounds the first coordinate modulo finite sets, by domination.

## Main results

* `TodJump.exists_le_bound`: the combinatorial core;
* `jumpProp`: the jump lemma `JumpProp`.

## References

* A. Dow and K. P. Hart, *Compact spaces with a ℙ-diagonal*, Indag. Math. 27 (2016) 721–726,
  for the statement, which they attribute to S. Todorčević, *Partition Problems in Topology*,
  Contemp. Math. 84, AMS, 1989, Theorem 1.3. That book was not consulted.
* L. Fontanella and B. Veličković, arXiv:1110.0614, §4, for the oscillation method used here.
  The step from nodes to oscillations is proved here by a different argument (a jump lemma) from
  the one given there.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1090

namespace TodJump

variable {n : ℕ}

/-- Append the value `v` to the `j`-th sequence of the tuple `τ`. -/
def extend (τ : Fin n → List ℕ) (j : Fin n) (v : ℕ) : Fin n → List ℕ :=
  Function.update τ j (τ j ++ [v])

/-- Lengths of the sequences of `extend τ j v`. -/
theorem length_extend (τ : Fin n → List ℕ) (j i : Fin n) (v : ℕ) :
    (extend τ j v i).length = if i = j then (τ j).length + 1 else (τ i).length := by
  unfold extend
  split_ifs with h
  · subst h; simp
  · simp only [Function.update_of_ne h]

/-- Each sequence of `τ` is a prefix of the corresponding sequence of `extend τ j v`. -/
theorem prefix_extend (τ : Fin n → List ℕ) (j i : Fin n) (v : ℕ) : τ i <+: extend τ j v i := by
  unfold extend
  by_cases h : i = j
  · subst h; simp only [Function.update_self, List.prefix_append]
  · simp only [Function.update_of_ne h, List.prefix_rfl]

/-- If `f` extends `t`, it extends `t` followed by the next value of `f`. -/
theorem extends_append {f : ℕ → ℕ} {t : List ℕ} (h : Extends f t) :
    Extends f (t ++ [f t.length]) := by
  intro i hi
  simp only [List.length_append, List.length_singleton] at hi
  rcases Nat.lt_succ_iff_lt_or_eq.1 hi with hi | rfl
  · rw [List.getElem_append_left hi]; exact h i hi
  · simp only [Std.le_refl, List.getElem_append_right, tsub_self, List.getElem_cons_zero]

/-- Extending a tuple adds one to the total length. -/
theorem sum_length_extend (τ : Fin n → List ℕ) (j : Fin n) (v : ℕ) :
    ∑ i, (extend τ j v i).length = ∑ i, (τ i).length + 1 := by
  have h : ∀ i, (extend τ j v i).length = (τ i).length + if j = i then 1 else 0 := by
    intro i
    rw [length_extend]
    by_cases hij : i = j
    · subst hij; simp
    · simp [hij, Ne.symm hij]
  simp only [h, Finset.sum_add_distrib, Finset.sum_ite_eq, Finset.mem_univ, ite_true]

variable (L : (Fin n → List ℕ) → ℕ) (σ : Fin n → List ℕ)

open scoped Classical in
/-- The finite set of tuples reachable from `σ` in `k` steps, each step appending to one
coordinate of the current tuple `τ` a value at most `L τ`. -/
def level : ℕ → Finset (Fin n → List ℕ)
  | 0 => {σ}
  | k + 1 => (level k).biUnion fun τ ↦
      (Finset.univ ×ˢ Finset.range (L τ + 1)).image fun x ↦ extend τ x.1 x.2

/-- A bound for the values revealed at position `p`: the largest `L τ` over the tuples reachable in
at most `n * p` steps. -/
def bound (p : ℕ) : ℕ :=
  (Finset.range (n * p + 1)).sup fun k ↦ (level L σ k).sup L

/-- One step of the path of a tuple of functions `f`: reveal the next value of some coordinate
whose next value is at most `L τ`. -/
def next (f : Fin n → ℕ → ℕ) (τ : Fin n → List ℕ) : Fin n → List ℕ :=
  if h : ∃ j, f j (τ j).length ≤ L τ then extend τ h.choose (f h.choose (τ h.choose).length)
  else τ

variable {L σ}

/-- An admissible extension of a tuple reachable in `k` steps is reachable in `k + 1` steps. -/
theorem mem_level_succ {τ : Fin n → List ℕ} {k : ℕ} (hτ : τ ∈ level L σ k) (j : Fin n) {v : ℕ}
    (hv : v ≤ L τ) : extend τ j v ∈ level L σ (k + 1) := by
  classical
  simp only [level, Finset.mem_biUnion, Finset.mem_image, Finset.mem_product, Finset.mem_univ,
    Finset.mem_range, true_and, Prod.exists]
  exact ⟨τ, hτ, j, v, Nat.lt_succ_of_le hv, rfl⟩

/-- When some coordinate's next value is at most `L τ`, `next` reveals such a value. -/
theorem next_eq {f : Fin n → ℕ → ℕ} {τ : Fin n → List ℕ} (h : ∃ j, f j (τ j).length ≤ L τ) :
    ∃ j, f j (τ j).length ≤ L τ ∧ next L f τ = extend τ j (f j (τ j).length) :=
  ⟨h.choose, h.choose_spec, by unfold next; split_ifs; rfl⟩

/-- **The combinatorial core of the jump lemma.** If every extension of `σ` followed by `f` has a
coordinate whose next value is at most `L τ`, then every position `p` beyond the lengths of `σ`
has a coordinate whose value at `p` is at most `bound L σ p`. -/
theorem exists_le_bound (f : Fin n → ℕ → ℕ) (hσ : ∀ j, Extends (f j) (σ j))
    (hH : ∀ τ : Fin n → List ℕ, (∀ j, σ j <+: τ j) → (∀ j, Extends (f j) (τ j)) →
      ∃ j, f j (τ j).length ≤ L τ)
    (p : ℕ) (hp : ∀ j, (σ j).length ≤ p) : ∃ j, f j p ≤ bound L σ p := by
  set path : ℕ → Fin n → List ℕ := fun k ↦ (next L f)^[k] σ with hpath
  have hsucc : ∀ k, path (k + 1) = next L f (path k) := fun k ↦
    Function.iterate_succ_apply' _ _ _
  -- The invariants of the path.
  have inv : ∀ k, (∀ j, Extends (f j) (path k j)) ∧ (∀ j, σ j <+: path k j) ∧
      path k ∈ level L σ k ∧ ∑ j, (path k j).length = ∑ j, (σ j).length + k := by
    intro k
    induction k with
    | zero => exact ⟨hσ, fun _ ↦ List.prefix_refl _, Finset.mem_singleton_self _, rfl⟩
    | succ k ih =>
      obtain ⟨hext, hpre, hlev, hsum⟩ := ih
      obtain ⟨j, hj, he⟩ := next_eq (hH _ hpre hext)
      rw [hsucc, he]
      refine ⟨fun i ↦ ?_, fun i ↦ (hpre i).trans (prefix_extend _ _ _ _),
        mem_level_succ hlev j hj, by rw [sum_length_extend, hsum, add_assoc]⟩
      by_cases hij : i = j
      · subst hij; simpa only [extend, Function.update_self] using extends_append (hext i)
      · simpa only [extend, Function.update_of_ne hij] using hext i
  -- Each step reveals at most one more value of each coordinate, bounded by `L`.
  have hstep : ∀ k j, (path (k + 1) j).length ≤ (path k j).length + 1 ∧
      ((path (k + 1) j).length ≠ (path k j).length → f j (path k j).length ≤ L (path k)) := by
    intro k j
    obtain ⟨i, hi, he⟩ := next_eq (hH _ (inv k).2.1 (inv k).1)
    rw [hsucc, he, length_extend]
    by_cases hji : j = i
    · subst hji; simpa only [↓reduceIte, Std.le_refl, ne_eq, Nat.add_eq_left, one_ne_zero,
        not_false_eq_true, forall_const, true_and] using hi
    · simp only [hji, ↓reduceIte, le_add_iff_nonneg_right, zero_le, ne_eq, not_true_eq_false,
        IsEmpty.forall_iff, and_self]
  -- Some coordinate is longer than `p` after `n * p + 1` steps.
  obtain ⟨j, hj⟩ : ∃ j, p < (path (n * p + 1) j).length := by
    by_contra hc
    push Not at hc
    have h1 := (inv (n * p + 1)).2.2.2
    have h2 : ∑ j, (path (n * p + 1) j).length ≤ ∑ _j : Fin n, p := Finset.sum_le_sum fun j _ ↦ hc j
    simp only [Finset.sum_const, Finset.card_univ, Fintype.card_fin, smul_eq_mul] at h2
    omega
  -- The first step at which it becomes longer than `p` reveals its value at `p`.
  classical
  have hex : ∃ k, p < (path k j).length := ⟨_, hj⟩
  set k₀ := Nat.find hex with hk₀
  have hk₀p : p < (path k₀ j).length := Nat.find_spec hex
  have hk₀le : k₀ ≤ n * p + 1 := Nat.find_min' hex hj
  have hk₀pos : k₀ ≠ 0 := by
    intro h0
    rw [h0] at hk₀p
    exact absurd (hp j) (by simpa only [not_le, hpath, Function.iterate_zero, id_eq] using hk₀p)
  obtain ⟨k, hk⟩ : ∃ k, k₀ = k + 1 := Nat.exists_eq_succ_of_ne_zero hk₀pos
  rw [hk] at hk₀p hk₀le
  have hkp : (path k j).length ≤ p := not_lt.1 (Nat.find_min hex (show k < k₀ by omega))
  obtain ⟨hs1, hs2⟩ := hstep k j
  have heq : (path k j).length = p := by omega
  refine ⟨j, ?_⟩
  calc f j p = f j (path k j).length := by rw [heq]
    _ ≤ L (path k) := hs2 (by omega)
    _ ≤ (level L σ k).sup L := Finset.le_sup (inv k).2.2.1
    _ ≤ bound L σ p :=
      Finset.le_sup (f := fun k ↦ (level L σ k).sup L) (Finset.mem_range.2 (by omega))

end TodJump

open TodJump in
/-- **The jump lemma.** For an uncountable family of `n`-tuples (`n ≥ 1`) whose first
coordinates form a family that is unbounded on every uncountable subfamily, and whose first
coordinate is eventually the smallest, every node with uncountably many followers has a jumpable
extension. -/
theorem jumpProp : JumpProp := by
  intro n _ G Ξ hmin hunb σ hσ
  by_contra hno
  push Not at hno
  have hL : ∀ τ : Fin n → List ℕ, ∃ L : ℕ, (∀ j, σ j <+: τ j) →
      {ξ ∈ Ξ | Follows G τ ξ ∧ ∀ j, L < G ξ j (τ j).length}.Countable := by
    intro τ
    by_cases h : ∀ j, σ j <+: τ j
    · have h' := hno τ h
      simp only [Jumpable, not_forall, not_not] at h'
      obtain ⟨L, hL⟩ := h'
      exact ⟨L, fun _ ↦ hL⟩
    · exact ⟨0, fun h' ↦ absurd h' h⟩
  choose L hL using hL
  set E : Set OmegaOne := ⋃ τ : Fin n → List ℕ,
    {ξ ∈ Ξ | Follows G τ ξ ∧ (∀ j, σ j <+: τ j) ∧ ∀ j, L τ < G ξ j (τ j).length} with hEdef
  have hE : E.Countable := by
    refine countable_iUnion fun τ ↦ ?_
    by_cases h : ∀ j, σ j <+: τ j
    · refine (hL τ h).mono fun ξ hξ ↦ ?_
      exact ⟨hξ.1, hξ.2.1, hξ.2.2.2⟩
    · refine countable_empty.mono fun ξ hξ ↦ ?_
      exact h hξ.2.2.1
  set U : Set OmegaOne := {ξ ∈ Ξ | Follows G σ ξ} \ E with hUdef
  have hU : ¬ U.Countable := fun h ↦
    hσ ((h.union hE).mono fun ξ hξ ↦ by by_cases hξE : ξ ∈ E <;> simp_all [U])
  obtain ⟨ξ, hξU, hξ⟩ := hunb U (sdiff_subset.trans (sep_subset _ _)) hU (bound L σ)
  apply hξ
  have hH : ∀ τ : Fin n → List ℕ, (∀ j, σ j <+: τ j) → (∀ j, Extends (G ξ j) (τ j)) →
      ∃ j, G ξ j (τ j).length ≤ L τ := by
    intro τ hpre hf
    by_contra hc
    push Not at hc
    exact hξU.2 (mem_iUnion.2 ⟨τ, hξU.1.1, hf, hpre, hc⟩)
  have hdom : ∀ᶠ p in atTop, ∀ j, G ξ 0 p ≤ G ξ j p :=
    eventually_all.2 fun j ↦ hmin ξ hξU.1.1 j
  have hlen : ∀ᶠ p in atTop, ∀ j, (σ j).length ≤ p :=
    eventually_all.2 fun j ↦ eventually_ge_atTop _
  filter_upwards [hdom, hlen] with p h1 h2
  obtain ⟨j, hj⟩ := exists_le_bound (G ξ) hξU.1.2 hH p h2
  exact (h1 j).trans hj

end TopologyByExample.OpenProblems.Solutions.TbeOp1090

end
end _Consolidated_007

-- Source: TbeOp2870.lean
section _Consolidated_008

/-!
# TBE-OP-2870: a solvable sequentially complete totally minimal group need not be compact

We disprove `RecentProgress3Part1.SolvableSequentiallyCompleteTotallyMinimalIsCompact`, the
solvable case of Question 8.17(iii) of D. Dikranjan and M. Megrelishvili (*Minimality conditions
in topological groups*, Recent Progress in General Topology III, 2014). The question was read in
the authors' October 2013 version of the survey, not in the published edition. Question 8.17(ii)
asks whether every solvable (in particular, metabelian) countably compact totally minimal group
is compact, and (iii) asks whether "countably compact" can be weakened to "sequentially complete"
also in the nilpotent (solvable, metabelian) case: is every solvable sequentially complete totally
minimal group compact? A group is sequentially complete if every Cauchy sequence converges.

The answer is no, witnessed by the group `Iso⁺(ℂ) ≅ ℂ ⋊ 𝕋` of orientation-preserving
isometries of the plane. W. Xi and M. Shlossberg (*C-minimal topological groups*, Forum Math.
33 (2021); arXiv:2010.03208, Remark 3.12 and Example 3.13; read directly) present it as a
metabelian totally minimal Lie group that is not compact, answering Question 3.10(b) of the same
survey; they do not mention Question 8.17. That it also answers Question 8.17(iii) is a direct
consequence (a Lie group is complete, hence sequentially complete) that is not stated in their
paper. The proof of total minimality used here
(`TbeOp1173.PlaneMotion.isOpenMap_of_continuous_surjective`) is the agents' own elementary
argument and may differ from the references Xi and Shlossberg cite; sequential completeness and
non-compactness are checked directly (`TbeOp1173.PlaneMotion.isSequentiallyCompleteGroup`,
`TbeOp1173.PlaneMotion.not_compactSpace`).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2870

open TopologyByExample.OpenProblems

/-- **TBE-OP-2870** fails: the plane motion group `ℂ ⋊ 𝕋` is a solvable, sequentially complete,
totally minimal topological group that is not compact. -/
theorem disproved :
    ¬ RecentProgress3Part1.SolvableSequentiallyCompleteTotallyMinimalIsCompact := fun h ↦
  TbeOp1173.PlaneMotion.not_compactSpace (h TbeOp1173.PlaneMotion
    TbeOp1173.PlaneMotion.isSequentiallyCompleteGroup
    TbeOp1173.PlaneMotion.isTotallyMinimalGroup TbeOp1173.PlaneMotion.isSolvableGroup)

end TopologyByExample.OpenProblems.Solutions.TbeOp2870

end
end _Consolidated_008

-- Source: TbeOp3300.lean
section _Consolidated_009

/-!
# TBE-OP-3300: a metabelian sequentially complete totally minimal group need not be compact

We disprove `RecentProgress3Part1.MetabelianSequentiallyCompleteTotallyMinimalIsCompact`, the
metabelian case of Question 8.17(iii) of D. Dikranjan and M. Megrelishvili (*Minimality conditions
in topological groups*, Recent Progress in General Topology III, 2014). The question was read in
the authors' October 2013 version of the survey, not in the published edition. Question 8.17(ii)
asks whether every solvable (in particular, metabelian) countably compact totally minimal group
is compact, and (iii) asks whether "countably compact" can be weakened to "sequentially complete"
also in the nilpotent (solvable, metabelian) case: is every metabelian sequentially complete totally
minimal group compact? A group is sequentially complete if every Cauchy sequence converges.

The answer is no, witnessed by the group `Iso⁺(ℂ) ≅ ℂ ⋊ 𝕋` of orientation-preserving
isometries of the plane. W. Xi and M. Shlossberg (*C-minimal topological groups*, Forum Math.
33 (2021); arXiv:2010.03208, Remark 3.12 and Example 3.13; read directly) present it as a
metabelian totally minimal Lie group that is not compact, answering Question 3.10(b) of the same
survey; they do not mention Question 8.17. That it also answers Question 8.17(iii) is a direct
consequence (a Lie group is complete, hence sequentially complete) that is not stated in their
paper. The proof of total minimality used here
(`TbeOp1173.PlaneMotion.isOpenMap_of_continuous_surjective`) is the agents' own elementary
argument and may differ from the references Xi and Shlossberg cite; sequential completeness and
non-compactness are checked directly (`TbeOp1173.PlaneMotion.isSequentiallyCompleteGroup`,
`TbeOp1173.PlaneMotion.not_compactSpace`).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3300

open TopologyByExample.OpenProblems

/-- **TBE-OP-3300** fails: the plane motion group `ℂ ⋊ 𝕋` is a metabelian, sequentially complete,
totally minimal topological group that is not compact. -/
theorem disproved :
    ¬ RecentProgress3Part1.MetabelianSequentiallyCompleteTotallyMinimalIsCompact := fun h ↦
  TbeOp1173.PlaneMotion.not_compactSpace (h TbeOp1173.PlaneMotion
    TbeOp1173.PlaneMotion.isSequentiallyCompleteGroup
    TbeOp1173.PlaneMotion.isTotallyMinimalGroup TbeOp1173.PlaneMotion.isMetabelianGroup)

end TopologyByExample.OpenProblems.Solutions.TbeOp3300

end
end _Consolidated_009

-- Source: TbeOp0322/FlatBounds.lean
section _Consolidated_010

/-!
# Estimates for powers in the centralizer argument

Work on a common small length ball with compact closure. Conjugation by a
point there has a uniform Lipschitz bound. Telescoping first bounds the
commutator with a long power, then the error in replacing a power of a product
by the product of powers.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0322

open Function Topology Set Filter

open scoped Pointwise

namespace Flat

variable {G : Type} [Group G] [TopologicalSpace G]

/-- Common constants for the length estimates near the identity. -/
structure Control (L : EscapeLength G) where
  /-- Radius of the ball where all estimates apply. -/
  r : ℝ
  /-- Uniform conjugation bound. -/
  K : ℝ
  /-- Uniform commutator bound. -/
  C : ℝ
  /-- Positive radius. -/
  rpos : 0 < r
  /-- Positive conjugation constant. -/
  kpos : 0 < K
  /-- Positive commutator constant. -/
  cpos : 0 < C
  /-- The small closed ball is compact. -/
  compact : IsCompact {x | L x ≤ r}
  /-- Uniform conjugation bound on the ball. -/
  conj : ∀ x y, L x ≤ r → L (x * y * x⁻¹) ≤ K * L y
  /-- Local quadratic estimate. -/
  comm : ∀ x y, L x ≤ r → L y ≤ r → L (x * y * x⁻¹ * y⁻¹) ≤ C * L x * L y
  /-- Remaining in this ball controls the escape time. -/
  escape : ∀ x (n : ℕ), (∀ j ≤ n, L (x ^ j) ≤ r) → n * L x ≤ 1

/-- A compact neighborhood and the local hypotheses supply common constants. -/
theorem control [LocallyCompactSpace G] (L : EscapeLength G)
    (h : CommBound L) : Nonempty (Control L) := by
  obtain ⟨C, r, hc, hr, hm⟩ := h
  obtain ⟨U, hu, he⟩ := L.escape
  obtain ⟨A, ha, hi, hs⟩ :=
    exists_compact_subset isOpen_interior (mem_interior_iff_mem_nhds.mpr hu)
  obtain ⟨ε, hε, ht⟩ := L.small A (mem_interior_iff_mem_nhds.mp hi)
  obtain ⟨K, hk, hK⟩ := L.conj A ha
  let d := min ε r / 2
  have hd : 0 < d := by unfold d; positivity
  have hd' : d < min ε r := by unfold d; linarith [lt_min hε hr]
  have hb (x) (hx : L x ≤ d) : x ∈ A :=
    ht x (hx.trans_lt (hd'.trans_le (min_le_left _ _)))
  have hl : d < r := hd'.trans_le (min_le_right _ _)
  refine ⟨⟨d, K, C, hd, hk, hc, ?_, fun x y hx ↦ hK x (hb x hx) y,
    fun x y hx hy ↦ hm x y (hx.trans_lt hl) (hy.trans_lt hl), ?_⟩⟩
  · exact ha.of_isClosed_subset (isClosed_le L.continuous continuous_const)
      (fun x hx ↦ hb x hx)
  · exact fun x n h ↦ he x n fun j hj ↦ interior_subset (hs (hb _ (h j hj)))

namespace Control

variable {L : EscapeLength G} (D : Control L)

private theorem le_radius {x : G} {n j : ℕ} {δ : ℝ} (hx : n * L x ≤ δ)
    (hd : δ ≤ D.r) (hj : j ≤ n) : L (x ^ j) ≤ D.r :=
  (length_pow L.one L.mul x j).trans
    ((mul_le_mul_of_nonneg_right (Nat.cast_le.mpr hj) (L.nonneg _)).trans (hx.trans hd))

/-- A telescoping bound for commuting with a power whose partial powers are small. -/
theorem commute_power (z x : G) (n : ℕ) (hx : n * L x ≤ D.r) :
    L (z * x ^ n * z⁻¹ * (x ^ n)⁻¹) ≤ n * (D.K * L (z * x * z⁻¹ * x⁻¹)) := by
  induction n with
  | zero => simp only [pow_zero, mul_one, mul_inv_cancel, inv_one, L.one, CharP.cast_eq_zero,
      zero_mul, Std.le_refl]
  | succ n ih =>
    have hle : (n : ℝ) * L x ≤ D.r :=
      (mul_le_mul_of_nonneg_right (Nat.cast_le.mpr (Nat.le_succ n)) (L.nonneg x)).trans hx
    have he : z * x ^ (n + 1) * z⁻¹ * (x ^ (n + 1))⁻¹ =
        (z * x ^ n * z⁻¹ * (x ^ n)⁻¹) * (x ^ n * (z * x * z⁻¹ * x⁻¹) * (x ^ n)⁻¹) := by
      rw [pow_succ]
      group
    rw [he, Nat.cast_succ, add_mul, one_mul]
    exact (L.mul _ _).trans (add_le_add (ih hle)
      (D.conj _ _ ((length_pow L.one L.mul x n).trans hle)))

/-- Bound the error from moving one factor past previous powers at each step. -/
theorem product_power (x a : G) (n : ℕ) {δ : ℝ} (hd : δ ≤ D.r)
    (hx : n * L x ≤ δ) (ha : n * L a ≤ δ) :
    L ((x * a) ^ n * (x ^ n * a ^ n)⁻¹) ≤ n * (D.K * (D.C * δ * L x)) := by
  induction n with
  | zero => simp only [pow_zero, mul_one, inv_one, L.one, CharP.cast_eq_zero, zero_mul, Std.le_refl]
  | succ n ih =>
    have hn (y : G) : (n : ℝ) * L y ≤ (↑(n + 1) : ℝ) * L y :=
      mul_le_mul_of_nonneg_right (Nat.cast_le.mpr (Nat.le_succ n)) (L.nonneg y)
    have h₁ := (hn x).trans hx
    have h₂ := (hn a).trans ha
    have hax := (length_pow L.one L.mul a n).trans h₂
    have hx' : L x ≤ D.r := by
      simpa only [Nat.succ_eq_add_one, zero_add,
          pow_one] using D.le_radius hx hd (Nat.succ_pos n : 1 ≤ n + 1)
    have he : (x * a) ^ (n + 1) * (x ^ (n + 1) * a ^ (n + 1))⁻¹ =
        ((x * a) ^ n * (x ^ n * a ^ n)⁻¹) *
        (x ^ n * (a ^ n * x * (a ^ n)⁻¹ * x⁻¹) * (x ^ n)⁻¹) := by
      rw [pow_succ, pow_succ, pow_succ]
      group
    rw [he, Nat.cast_succ, add_mul, one_mul]
    apply (L.mul _ _).trans
    apply add_le_add (ih h₁ h₂)
    apply (D.conj _ _ ((length_pow L.one L.mul x n).trans (h₁.trans hd))).trans
    apply mul_le_mul_of_nonneg_left _ D.kpos.le
    exact (D.comm _ _ (hax.trans hd) hx').trans
      (mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_left hax D.cpos.le) (L.nonneg _))

end Control
end Flat

end TopologyByExample.OpenProblems.Solutions.TbeOp0322

end
end _Consolidated_010

-- Source: TbeOp1090/TodDensityCore.lean
section _Consolidated_011

/-!
# A theorem of Todorčević on `𝔟 = ℵ₁`: realising oscillations

Given a chain `F` (`IsTodChain F`) and an uncountable family of points `a ξ` and increasing tuples
`s ξ` of `ω₁`, interleaved along the index `ξ`, we show from the jump lemma `JumpProp` that the
oscillations of `F (a η)` over the tuple `F (s ξ ·)`, for `η < ξ`, realise every tuple
`b + r + 1` (`r : ℕ`) for one fixed tuple `b`.

The proof alternates jumps of a lower node (a finite sequence followed by uncountably many of
the functions `F (a ξ)`) and of an upper node (a tuple of finite sequences followed by uncountably
many of the tuples `F (s ξ ·)`), each jump adding exactly one upward crossing in every coordinate.
At the end, a lower function is chosen from a countable dense set, and an upper tuple jumping
above it is found among the followers of the upper node; beyond the nodes no further upward
crossings occur.

## Main results

* `TodDensity.stepA`, `TodDensity.stepB`: the two kinds of jumps;
* `TodDensity.exists_osc_eq`: the oscillations realise `b + r + 1` for every `r`.

## References

* A. Dow and K. P. Hart, *Compact spaces with a ℙ-diagonal*, Indag. Math. 27 (2016) 721–726,
  for the statement, which they attribute to S. Todorčević, *Partition Problems in Topology*,
  Contemp. Math. 84, AMS, 1989, Theorem 1.3. That book was not consulted.
* L. Fontanella and B. Veličković, arXiv:1110.0614, §4, for the oscillation method used here.
  The step from nodes to oscillations is proved here by a different argument (a jump lemma) from
  the one given there.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1090

namespace TodDensity

/-! ## Finite sequences -/

theorem length_pre (h : ℕ → ℕ) (P : ℕ) : (pre h P).length = P := by
  simp only [pre, List.length_ofFn]

theorem extends_of_prefix {f : ℕ → ℕ} {t t' : List ℕ} (h : t <+: t') (hf : Extends f t') :
    Extends f t := by
  intro i hi
  rw [hf i (lt_of_lt_of_le hi h.length_le)]
  exact (h.getElem hi).symm

theorem le_sum_of_extends {f : ℕ → ℕ} {t : List ℕ} (hf : Extends f t) {i : ℕ}
    (hi : i < t.length) : f i ≤ t.sum := by
  rw [hf i hi]
  exact List.le_sum_of_mem (List.getElem_mem hi)

theorem eq_of_extends {f f' : ℕ → ℕ} {t : List ℕ} (hf : Extends f t) (hf' : Extends f' t)
    {i : ℕ} (hi : i < t.length) : f i = f' i := by
  rw [hf i hi, hf' i hi]

/-! ## Lower and upper nodes -/

/-- Within `Ξ`, for every bound `L` uncountably many of the functions `lo ξ` extend `τ` and exceed
`L` at the first place not fixed by `τ`. -/
def JumpableL (lo : OmegaOne → ℕ → ℕ) (Ξ : Set OmegaOne) (τ : List ℕ) : Prop :=
  ∀ L : ℕ, ¬ {ξ ∈ Ξ | Extends (lo ξ) τ ∧ L < lo ξ τ.length}.Countable

variable {n : ℕ} {lo : OmegaOne → ℕ → ℕ} {Ξl : Set OmegaOne} {G : OmegaOne → Fin n → ℕ → ℕ}
  {Ξu : Set OmegaOne}

/-- The state after a jump of the upper node: the lower node `τ` is shorter than the upper
sequences, the lower function is below the upper ones at the last place of `τ`, and the upward
crossings strictly inside `τ` are counted by `V`. -/
def StI (lo : OmegaOne → ℕ → ℕ) (Ξl : Set OmegaOne) (G : OmegaOne → Fin n → ℕ → ℕ)
    (Ξu : Set OmegaOne) (τ : List ℕ) (σ : Fin n → List ℕ) (V : Fin n → ℕ) : Prop :=
  JumpableL lo Ξl τ ∧ Jumpable G Ξu σ ∧ 1 ≤ τ.length ∧ (∀ j, τ.length < (σ j).length) ∧
    ∀ j (f g : ℕ → ℕ), Monotone f → Monotone g → Extends f τ → Extends g (σ j) →
      f (τ.length - 1) ≤ g (τ.length - 1) ∧ cnt f g (τ.length - 1) = V j

/-- The state after a jump of the lower node: the upper sequences are shorter than `τ`, and the
upward crossings strictly inside the `j`-th upper sequence are counted by `W j`. -/
def StII (lo : OmegaOne → ℕ → ℕ) (Ξl : Set OmegaOne) (G : OmegaOne → Fin n → ℕ → ℕ)
    (Ξu : Set OmegaOne) (τ : List ℕ) (σ : Fin n → List ℕ) (W : Fin n → ℕ) : Prop :=
  JumpableL lo Ξl τ ∧ Jumpable G Ξu σ ∧ (∀ j, (σ j).length < τ.length) ∧
    ∀ j (f g : ℕ → ℕ), Monotone f → Monotone g → Extends f τ → Extends g (σ j) →
      cnt f g ((σ j).length - 1) = W j

/-- The jump property for the lower family. -/
def JumpL (lo : OmegaOne → ℕ → ℕ) (Ξl : Set OmegaOne) : Prop :=
  ∀ τ : List ℕ, ¬ {ξ ∈ Ξl | Extends (lo ξ) τ}.Countable → ∃ τ', τ <+: τ' ∧ JumpableL lo Ξl τ'

/-- The jump property for the upper family. -/
def JumpU (G : OmegaOne → Fin n → ℕ → ℕ) (Ξu : Set OmegaOne) : Prop :=
  ∀ σ : Fin n → List ℕ, ¬ {ξ ∈ Ξu | Follows G σ ξ}.Countable →
    ∃ σ', (∀ j, σ j <+: σ' j) ∧ Jumpable G Ξu σ'

/-- A jumpable lower node fixing the first `P` values of one function of an uncountable set. -/
theorem exists_jumpableL_restrict (hJl : JumpL lo Ξl) {E : Set OmegaOne} (hEΞ : E ⊆ Ξl)
    (hE : ¬ E.Countable) (P : ℕ) : ∃ η ∈ E, ∃ τ', JumpableL lo Ξl τ' ∧ P ≤ τ'.length ∧
      ∀ f, Extends f τ' → ∀ i < P, f i = lo η i := by
  obtain ⟨η, hη, hfib⟩ := exists_not_countable_fiber hE fun ξ ↦ pre (lo ξ) P
  obtain ⟨τ', hpre, hτ'⟩ := hJl (pre (lo η) P) fun hc ↦ hfib (hc.mono fun ξ hξ ↦ by
    exact ⟨hEΞ hξ.1, by rw [← hξ.2]; exact extends_pre_self _ _⟩)
  refine ⟨η, hη, τ', hτ', ?_, fun f hf ↦ extends_pre_iff.1 (extends_of_prefix hpre hf)⟩
  simpa only [length_pre] using hpre.length_le

/-- A jumpable upper node fixing the first `Q` values of one tuple of an uncountable set. -/
theorem exists_jumpable_restrict (hJu : JumpU G Ξu) {E : Set OmegaOne} (hEΞ : E ⊆ Ξu)
    (hE : ¬ E.Countable) (Q : ℕ) : ∃ ξ ∈ E, ∃ σ', Jumpable G Ξu σ' ∧ (∀ j, Q ≤ (σ' j).length) ∧
      ∀ j f, Extends f (σ' j) → ∀ i < Q, f i = G ξ j i := by
  obtain ⟨ξ, hξ, hfib⟩ := exists_not_countable_fiber hE fun ξ (j : Fin n) ↦ pre (G ξ j) Q
  obtain ⟨σ', hpre, hσ'⟩ := hJu (fun j ↦ pre (G ξ j) Q) fun hc ↦ hfib (hc.mono fun ζ hζ ↦ by
    exact ⟨hEΞ hζ.1, fun j ↦ by
      change Extends (G ζ j) (pre (G ξ j) Q)
      rw [← congrFun hζ.2 j]
      exact extends_pre_self _ _⟩)
  refine ⟨ξ, hξ, σ', hσ', fun j ↦ ?_, fun j f hf ↦
    extends_pre_iff.1 (extends_of_prefix (hpre j) hf)⟩
  simpa only [length_pre] using (hpre j).length_le

/-- **Jump of the lower node**: one more upward crossing in every coordinate. -/
theorem stepA [NeZero n] (hJl : JumpL lo Ξl) {τ : List ℕ} {σ : Fin n → List ℕ} {V : Fin n → ℕ}
    (h : StI lo Ξl G Ξu τ σ V) : ∃ τ', StII lo Ξl G Ξu τ' σ fun j ↦ V j + 1 := by
  obtain ⟨hτ, hσ, h1, hlen, hcnt⟩ := h
  set l := Finset.univ.sup fun j ↦ (σ j).sum
  set P := (Finset.univ.sup fun j ↦ (σ j).length) + 1
  have hσP : ∀ j, (σ j).length < P := fun j ↦
    Nat.lt_succ_of_le (Finset.le_sup (f := fun j ↦ (σ j).length) (Finset.mem_univ j))
  have hτP : τ.length < P := (hlen 0).trans (hσP 0)
  obtain ⟨η, ⟨-, hητ, hηl⟩, τ', hτ', hP, hag⟩ :=
    exists_jumpableL_restrict hJl (sep_subset _ _) (hτ l) P
  refine ⟨τ', hτ', hσ, fun j ↦ (hσP j).trans_le hP, fun j f g hf hg hfτ' hgσ ↦ ?_⟩
  have hfτ : Extends f τ := fun i hi ↦ (hag f hfτ' i (hi.trans hτP)).trans (hητ i hi)
  have hfl : l < f τ.length := (hag f hfτ' _ hτP).symm ▸ hηl
  have hgl : ∀ i < (σ j).length, g i ≤ l := fun i hi ↦
    (le_sum_of_extends hgσ hi).trans (Finset.le_sup (f := fun j ↦ (σ j).sum) (Finset.mem_univ j))
  obtain ⟨hle, hc⟩ := hcnt j f g hf hg hfτ hgσ
  have hlj := hlen j
  have hup : IsUp f g (τ.length - 1) := by
    refine ⟨hle, ?_⟩
    rw [Nat.sub_add_cancel h1]
    exact (hgl _ hlj).trans_lt hfl
  rw [cnt_eq_of_le (B₀ := τ.length) (by omega), ← Nat.sub_add_cancel h1, cnt_succ_of_isUp hup, hc]
  rintro m hm hmσ ⟨hfg, -⟩
  exact absurd ((hfl.trans_le (hf hm)).trans_le hfg) (not_lt.2 (hgl m (by omega)))

/-- **Jump of the upper node**: no new upward crossing. -/
theorem stepB [NeZero n] (hJu : JumpU G Ξu) {τ : List ℕ} {σ : Fin n → List ℕ} {W : Fin n → ℕ}
    (h : StII lo Ξl G Ξu τ σ W) : ∃ σ', StI lo Ξl G Ξu τ σ' W := by
  obtain ⟨hτ, hσ, hlen, hcnt⟩ := h
  set L := τ.sum
  obtain ⟨ξ, ⟨-, hξσ, hξL⟩, σ', hσ', hQ, hag⟩ :=
    exists_jumpable_restrict hJu (sep_subset _ _) (hσ L) (τ.length + 1)
  refine ⟨σ', hτ, hσ', Nat.one_le_of_lt (hlen 0), fun j ↦ hQ j, fun j f g hf hg hfτ hgσ' ↦ ?_⟩
  have hlj := hlen j
  have hgσ : Extends g (σ j) := fun i hi ↦ (hag j g hgσ' i (by omega)).trans (hξσ j i hi)
  have hgL : ∀ i, (σ j).length ≤ i → L < g i := fun i hi ↦
    ((hag j g hgσ' (σ j).length (by omega)).symm ▸ hξL j).trans_le (hg hi)
  have hfL : ∀ i < τ.length, f i ≤ L := fun i hi ↦ le_sum_of_extends hfτ hi
  refine ⟨(hfL _ (by omega)).trans (hgL _ (by omega)).le, ?_⟩
  rw [cnt_eq_of_le (B₀ := (σ j).length - 1) (by omega), hcnt j f g hf hg hfτ hgσ]
  rintro m hm hmτ ⟨-, hgf⟩
  exact absurd ((hfL _ (by omega)).trans_lt (hgL _ (by omega))) (not_lt.2 hgf.le)

/-- An initial state. -/
theorem exists_stII (hJl : JumpL lo Ξl) (hJu : JumpU G Ξu) (hl : ¬ Ξl.Countable)
    (hu : ¬ Ξu.Countable) : ∃ τ σ W, StII lo Ξl G Ξu τ σ W := by
  obtain ⟨σ, -, hσ⟩ := hJu (fun _ ↦ []) fun hc ↦ hu (hc.mono fun ξ hξ ↦ by
    exact ⟨hξ, fun _ i hi ↦ absurd hi (Nat.not_lt_zero _)⟩)
  set P := (Finset.univ.sup fun j ↦ (σ j).length) + 1
  have hσP : ∀ j, (σ j).length < P := fun j ↦
    Nat.lt_succ_of_le (Finset.le_sup (f := fun j ↦ (σ j).length) (Finset.mem_univ j))
  obtain ⟨-, -, τ, hτ, hP, -⟩ := exists_jumpableL_restrict hJl subset_rfl hl P
  refine ⟨τ, σ, fun j ↦ cnt (splice τ 0) (splice (σ j) 0) ((σ j).length - 1), hτ, hσ,
    fun j ↦ (hσP j).trans_le hP, fun j f g _ _ hfτ hgσ ↦ ?_⟩
  have hτj := (hσP j).trans_le hP
  refine cnt_congr (fun m hm ↦ ⟨?_, ?_⟩) (fun m hm ↦ ⟨?_, ?_⟩)
  · exact eq_of_extends hfτ (extends_splice _ _) (by omega)
  · exact eq_of_extends hfτ (extends_splice _ _) (by omega)
  · exact eq_of_extends hgσ (extends_splice _ _) (by omega)
  · exact eq_of_extends hgσ (extends_splice _ _) (by omega)

/-- States with every count `W + r`. -/
theorem exists_stII_add [NeZero n] (hJl : JumpL lo Ξl) (hJu : JumpU G Ξu) (hl : ¬ Ξl.Countable)
    (hu : ¬ Ξu.Countable) : ∃ W : Fin n → ℕ, ∀ r, ∃ τ σ, StII lo Ξl G Ξu τ σ fun j ↦ W j + r := by
  obtain ⟨τ₀, σ₀, W, h₀⟩ := exists_stII hJl hJu hl hu
  refine ⟨W, fun r ↦ ?_⟩
  induction r with
  | zero => exact ⟨τ₀, σ₀, by simpa only [add_zero] using h₀⟩
  | succ r ih =>
    obtain ⟨τ, σ, h⟩ := ih
    obtain ⟨σ', h'⟩ := stepB hJu h
    obtain ⟨τ', h''⟩ := stepA hJl h'
    exact ⟨τ', σ', h''⟩

/-- An uncountable set is nonempty. -/
theorem nonempty_of_not_countable {α : Type*} {s : Set α} (h : ¬ s.Countable) : s.Nonempty :=
  Set.ne_empty_iff_nonempty.1 fun h' ↦ h (h' ▸ countable_empty)

/-- An uncountable set of countable ordinals has elements above any given one. -/
theorem exists_gt_mem {Ξ : Set OmegaOne} (hΞ : ¬ Ξ.Countable) (x : OmegaOne) :
    ∃ ξ ∈ Ξ, x < ξ := by
  by_contra h
  push Not at h
  exact hΞ ((OmegaOne.countable_Iic x).mono fun ξ hξ ↦ h ξ hξ)

/-- The image of an uncountable set under a map injective on it is uncountable. -/
theorem not_countable_image {α β : Type*} {f : α → β} {Ξ U : Set α} (hf : InjOn f Ξ)
    (hU : U ⊆ Ξ) (hUc : ¬ U.Countable) : ¬ (f '' U).Countable := fun h ↦
  hUc (countable_of_injective_of_countable_image (hf.mono hU) h)

/-- **Realising oscillations.** For a chain `F` and an uncountable family of points `a ξ` and
monotone tuples `s ξ` above them, interleaved along `ξ`, there is a tuple `b` such that for every
`r` some `η < ξ` in the family have the oscillations of `F (a η)` over `F (s ξ j)` equal to
`b j + r + 1`. -/
theorem exists_osc_eq (hJ : JumpProp) {F : OmegaOne → ℕ → ℕ} (hF : IsTodChain F) {n : ℕ}
    {Ξ : Set OmegaOne} (hΞ : ¬ Ξ.Countable) (a : OmegaOne → OmegaOne)
    (s : OmegaOne → Fin n → OmegaOne) (hs : ∀ ξ ∈ Ξ, Monotone (s ξ))
    (has : ∀ ξ ∈ Ξ, ∀ j, a ξ < s ξ j)
    (hint : ∀ η ∈ Ξ, ∀ ξ ∈ Ξ, η < ξ → a η < a ξ ∧ ∀ j, s η j < a ξ) :
    ∃ b : Fin n → ℕ, ∀ r, ∃ η ∈ Ξ, ∃ ξ ∈ Ξ, η < ξ ∧
      ∀ j, osc (F (a η)) (F (s ξ j)) = b j + r + 1 := by
  classical
  rcases Nat.eq_zero_or_pos n with rfl | hn
  · refine ⟨fun _ ↦ 0, fun _ ↦ ?_⟩
    obtain ⟨η, hη⟩ : Ξ.Nonempty := nonempty_of_not_countable hΞ
    obtain ⟨ξ, hξ, hηξ⟩ := exists_gt_mem hΞ η
    exact ⟨η, hη, ξ, hξ, hηξ, fun j ↦ j.elim0⟩
  have : NeZero n := ⟨hn.ne'⟩
  have haInj : InjOn a Ξ := by
    intro η hη ξ hξ he
    by_contra hne
    rcases lt_or_gt_of_ne hne with h | h
    · exact (hint η hη ξ hξ h).1.ne he
    · exact (hint ξ hξ η hη h).1.ne he.symm
  have hsInj : InjOn (fun ξ ↦ s ξ 0) Ξ := by
    intro η hη ξ hξ he
    by_contra hne
    rcases lt_or_gt_of_ne hne with h | h
    · exact ((hint η hη ξ hξ h).2 0 |>.trans (has ξ hξ 0)).ne he
    · exact ((hint ξ hξ η hη h).2 0 |>.trans (has η hη 0)).ne he.symm
  -- The lower family.
  have hJl : JumpL (fun ξ ↦ F (a ξ)) Ξ := by
    intro τ hτ
    obtain ⟨σ', hpre, hjump⟩ := hJ 1 (fun ξ _ ↦ F (a ξ)) Ξ
      (fun _ _ _ ↦ EventuallyLE.refl _ _)
      (fun U hU hUc g ↦ by
        obtain ⟨_, ⟨ξ, hξ, rfl⟩, h⟩ := hF.unbounded _ (not_countable_image haInj hU hUc) g
        exact ⟨ξ, hξ, h⟩)
      (fun _ ↦ τ) (by simpa only [Follows, forall_const] using hτ)
    refine ⟨σ' 0, hpre 0, fun L ↦ ?_⟩
    simpa only [Fin.isValue, sep_and, Follows, Fin.forall_fin_one] using hjump L
  -- A countable dense set of lower functions.
  obtain ⟨η₀, -⟩ : Ξ.Nonempty := nonempty_of_not_countable hΞ
  have hdex : ∀ τ : List ℕ, ∃ η, (∃ ξ ∈ Ξ, Extends (F (a ξ)) τ) →
      η ∈ Ξ ∧ Extends (F (a η)) τ := fun τ ↦ by
    by_cases h : ∃ ξ ∈ Ξ, Extends (F (a ξ)) τ
    · obtain ⟨ξ, hξ, he⟩ := h
      exact ⟨ξ, fun _ ↦ ⟨hξ, he⟩⟩
    · exact ⟨η₀, fun h' ↦ absurd h' h⟩
  choose d hd using hdex
  obtain ⟨β, hβ⟩ := exists_forall_lt_of_countable (countable_range fun τ ↦ a (d τ))
  obtain ⟨δ, hδ⟩ := exists_forall_lt_of_countable (countable_range d)
  -- The upper family.
  set Ξ₀ := {ξ ∈ Ξ | δ ≤ ξ ∧ β < a ξ}
  have hΞ₀ : ¬ Ξ₀.Countable := by
    intro h
    refine hΞ ((h.union ((OmegaOne.countable_Iio δ).union (t := {ξ ∈ Ξ | a ξ ≤ β}) ?_)).mono
      fun ξ hξ ↦ ?_)
    · exact (mapsTo_image a {ξ ∈ Ξ | a ξ ≤ β}).countable_of_injOn
        (haInj.mono (sep_subset _ _)) ((OmegaOne.countable_Iic β).mono (by
          rintro _ ⟨ξ, ⟨-, h⟩, rfl⟩
          exact h))
    · by_cases h1 : δ ≤ ξ
      · by_cases h2 : β < a ξ
        · exact Or.inl ⟨hξ, h1, h2⟩
        · exact Or.inr (Or.inr ⟨hξ, not_lt.1 h2⟩)
      · exact Or.inr (Or.inl (not_le.1 h1))
  have hcov : Ξ₀ ⊆ ⋃ m₀ : ℕ, {ξ | ∀ j, ∀ m, m₀ ≤ m → F β m ≤ F (s ξ j) m} := by
    intro ξ hξ
    have : ∀ᶠ m in atTop, ∀ j, F β m ≤ F (s ξ j) m := eventually_all.2 fun j ↦
      hF.le _ _ (hξ.2.2.trans (has ξ hξ.1 j))
    obtain ⟨m₀, hm₀⟩ := eventually_atTop.1 this
    exact mem_iUnion.2 ⟨m₀, fun j m hm ↦ hm₀ m hm j⟩
  obtain ⟨m₀, hΞ₁⟩ := exists_not_countable_inter hΞ₀ _ hcov
  set Ξ₁ := Ξ₀ ∩ {ξ | ∀ j, ∀ m, m₀ ≤ m → F β m ≤ F (s ξ j) m}
  have hΞ₁Ξ : Ξ₁ ⊆ Ξ := fun ξ hξ ↦ hξ.1.1
  have hJu : JumpU (fun ξ j ↦ F (s ξ j)) Ξ₁ := by
    intro σ hσ
    refine hJ n (fun ξ j ↦ F (s ξ j)) Ξ₁ (fun ξ hξ j ↦ ?_) (fun U hU hUc g ↦ ?_) σ hσ
    · rcases (hs ξ (hΞ₁Ξ hξ) (Fin.zero_le j)).lt_or_eq with h | h
      · exact hF.le _ _ h
      · simp only [h]
        exact EventuallyLE.refl _ _
    · obtain ⟨_, ⟨ξ, hξ, rfl⟩, h⟩ :=
        hF.unbounded _ (not_countable_image hsInj (hU.trans hΞ₁Ξ) hUc) g
      exact ⟨ξ, hξ, h⟩
  obtain ⟨W, hW⟩ := exists_stII_add hJl hJu hΞ hΞ₁
  refine ⟨W, fun r ↦ ?_⟩
  obtain ⟨τ, σ, hτ, hσ, -, hcnt⟩ := hW (r + 1)
  obtain ⟨ζ, hζ, hζτ, -⟩ := nonempty_of_not_countable (hτ 0)
  obtain ⟨hηΞ, hητ⟩ := hd τ ⟨ζ, hζ, hζτ⟩
  set η := d τ
  obtain ⟨M₁, hM₁⟩ := eventually_atTop.1 (hF.le _ _ (hβ _ ⟨τ, rfl⟩))
  set M := max m₀ M₁
  obtain ⟨ξ, ⟨⟨hξΞ, hδξ, -⟩, hm₀⟩, hfol, hbig⟩ :=
    nonempty_of_not_countable (hσ (F (a η) M))
  refine ⟨η, hηΞ, ξ, hξΞ, (hδ _ ⟨τ, rfl⟩).trans_le hδξ, fun j ↦ ?_⟩
  have hfm := (hF.strictMono (a η)).monotone
  have hgm := (hF.strictMono (s ξ j)).monotone
  rw [osc_eq_cnt (B := (σ j).length - 1), hcnt j _ _ hfm hgm hητ (hfol j)]
  · rfl
  rintro m hm ⟨-, hup⟩
  by_cases hM : m + 1 ≤ M
  · exact absurd hup (not_lt.2 (((hfm hM).trans (hbig j).le).trans (hgm (by omega))))
  · exact absurd hup (not_lt.2 ((hM₁ (m + 1) (by omega)).trans (hm₀ j (m + 1) (by omega))))

end TodDensity

end TopologyByExample.OpenProblems.Solutions.TbeOp1090

end
end _Consolidated_011

-- Source: TbeOp0322/FlatLimit.lean
section _Consolidated_012

/-!
# Small roots of the limiting endpoint

Take an ultralimit of long powers that remain in a fixed compact ball.
For every positive integer n, dividing the exponents by n and discarding
the remainder yields an n-th root of the limit. Flatness guarantees that
each such root commutes with the given element.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0322

open Function Topology Set Filter

open scoped Pointwise

namespace Flat.Control

variable {G : Type} [Group G] [TopologicalSpace G]
    {L : EscapeLength G} (D : Control L)

private theorem limit_power (U : Ultrafilter G) (N : G → ℕ)
    (hN : ∀ x, N x * L x ≤ D.r) :
    ∃ a : G, Tendsto (fun x ↦ x ^ N x) (U : Filter G) (𝓝 a) := by
  let f (x : G) := x ^ N x
  have hm : ∀ x, L (f x) ≤ D.r :=
    fun x ↦ (length_pow L.one L.mul x _).trans (hN x)
  obtain ⟨a, _, ha⟩ := D.compact.ultrafilter_le_nhds (U.map f)
    (le_principal_iff.mpr (Ultrafilter.mem_map.mpr (univ_mem' hm)))
  exact ⟨a, ha⟩

variable [IsTopologicalGroup G]

private theorem commutes {U : Ultrafilter G} (hu : (U : Filter G) ≤ 𝓝 1)
    {z : G} (hz : FlatAt L z) {N : G → ℕ} (hN : ∀ x, N x * L x ≤ D.r)
    {a : G} (ha : Tendsto (fun x ↦ x ^ N x) (U : Filter G) (𝓝 a)) :
    Commute z a := by
  let w := z * a * z⁻¹ * a⁻¹
  suffices he : w = 1 by
    exact (mul_inv_eq_iff_eq_mul.mp (mul_inv_eq_one.mp he) : z * a = a * z)
  by_contra he
  have hw := L.pos w he
  let ε := L w / 2 / (D.K * D.r)
  have hp := mul_pos D.kpos D.rpos
  have hε : 0 < ε := div_pos (half_pos hw) hp
  have ht := L.continuous.continuousAt.tendsto.comp
    (((ha.const_mul z).mul_const z⁻¹).mul ha.inv)
  have hl : L w ≤ ε * (D.K * D.r) := by
    apply le_of_tendsto ht
    filter_upwards [(hz ε hε).filter_mono hu] with x hx
    calc
      _ ≤ N x * (D.K * L (z * x * z⁻¹ * x⁻¹)) := D.commute_power z x (N x) (hN x)
      _ ≤ N x * (D.K * (ε * L x)) := mul_le_mul_of_nonneg_left
        (mul_le_mul_of_nonneg_left hx D.kpos.le) (Nat.cast_nonneg _)
      _ = ε * (D.K * (N x * L x)) := by ring
      _ ≤ _ := mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_left (hN x) D.kpos.le) hε.le
  exact (half_lt_self hw).not_ge (by rwa [show ε * (D.K * D.r) = L w / 2 from
    div_mul_cancel₀ _ hp.ne'] at hl)

private theorem limit_div (L : EscapeLength G) {U : Ultrafilter G} (hu : (U : Filter G) ≤ 𝓝 1)
    {N : G → ℕ} {a b : G} (hb : Tendsto (fun x ↦ x ^ N x) (U : Filter G) (𝓝 b))
    (n : ℕ) (hn : 0 < n) (ha : Tendsto (fun x ↦ x ^ (N x / n)) (U : Filter G) (𝓝 a)) :
    a ^ n = b := by
  suffices L (b * (a ^ n)⁻¹) ≤ 0 by
    exact (mul_inv_eq_one.mp (by_contra fun h ↦ (L.pos _ h).not_ge this)).symm
  have ht := L.continuous.continuousAt.tendsto.comp (hb.mul (ha.pow n).inv)
  have h0 : Tendsto (fun x ↦ (n : ℝ) * L x) (U : Filter G) (𝓝 0) := by
    have hl : Tendsto L (U : Filter G) (𝓝 (L 1)) :=
      L.continuous.continuousAt.mono_left hu
    simpa only [L.one, mul_zero] using hl.const_mul (n : ℝ)
  apply le_of_tendsto_of_tendsto ht h0
  refine Eventually.of_forall fun x ↦ ?_
  have he : x ^ N x * ((x ^ (N x / n)) ^ n)⁻¹ = x ^ (N x % n) := by
    rw [mul_inv_eq_iff_eq_mul, ← pow_mul', ← pow_add, Nat.mod_add_div]
  change L (x ^ N x * ((x ^ (N x / n)) ^ n)⁻¹) ≤ _
  rw [he]
  exact (length_pow L.one L.mul x _).trans
    (mul_le_mul_of_nonneg_right (Nat.cast_le.mpr (Nat.mod_lt _ hn).le) (L.nonneg _))

/-- A limiting endpoint of bounded powers has arbitrarily small roots in the
centralizer. The roots can be chosen individually, one for each divisor. -/
theorem limit_roots {U : Ultrafilter G} (hu : (U : Filter G) ≤ 𝓝 1)
    {z : G} (hz : FlatAt L z) {N : G → ℕ} {δ : ℝ} (hd : δ ≤ D.r)
    (hN : ∀ x, N x * L x ≤ δ) :
    ∃ b : G, Tendsto (fun x ↦ x ^ N x) (U : Filter G) (𝓝 b) ∧
      ∀ n : ℕ, 0 < n → ∃ a : G, Commute z a ∧ n * L a ≤ δ ∧ a ^ n = b := by
  obtain ⟨b, hb⟩ := D.limit_power U _ fun x ↦ (hN x).trans hd
  refine ⟨b, hb, fun n hn ↦ ?_⟩
  let M (x : G) := N x / n
  have hm (x) : M x * L x ≤ D.r :=
    (mul_le_mul_of_nonneg_right (Nat.cast_le.mpr (Nat.div_le_self _ _))
      (L.nonneg x)).trans ((hN x).trans hd)
  obtain ⟨a, ha⟩ := D.limit_power U M hm
  refine ⟨a, D.commutes hu hz hm ha, ?_, limit_div L hu hb n hn ha⟩
  have ht := (L.continuous.continuousAt.tendsto.comp ha).const_mul (n : ℝ)
  apply le_of_tendsto ht
  refine Eventually.of_forall fun x ↦ ?_
  apply (mul_le_mul_of_nonneg_left (length_pow L.one L.mul x (M x)) (Nat.cast_nonneg n)).trans
  rw [← mul_assoc, ← Nat.cast_mul]
  exact (mul_le_mul_of_nonneg_right (Nat.cast_le.mpr (Nat.mul_div_le _ _))
    (L.nonneg _)).trans (hN x)

end Flat.Control

end TopologyByExample.OpenProblems.Solutions.TbeOp0322

end
end _Consolidated_012

-- Source: TbeOp0322/FlatShorter.lean
section _Consolidated_013

/-!
# Using a small root to shorten a coset representative

Choose the scale δ and the integer m so that mδ is fixed and mδ² is small.
A small root in the centralizer cancels the endpoint up to an error of order
δ². Divide the exponents by the endpoint time n to control all powers through
mn, using the crude length bound for each remainder.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0322

open Function Topology Set Filter

open scoped Pointwise

namespace Flat.Control

variable {G : Type} [Group G] [TopologicalSpace G]
    {L : EscapeLength G} (D : Control L)

/-- Choose parameters with enough time for the escape estimate and small total error. -/
theorem scale :
    ∃ (m : ℕ) (δ : ℝ), 0 < δ ∧ δ ≤ D.r ∧ m * δ = 4 ∧
      m * ((D.K * D.C + 1) * δ * δ) + 2 * δ ≤ D.r := by
  let T := 4 * (D.K * D.C + 1) + 2
  have ht : 1 < T := by unfold T; linarith [mul_pos D.kpos D.cpos]
  have hr := D.rpos
  have ht' : 0 < T := by linarith
  obtain ⟨m, hm⟩ := exists_nat_gt (T * 4 / D.r)
  have hmp : 0 < (m : ℝ) := lt_trans (by positivity) hm
  let δ : ℝ := 4 / m
  have hd : 0 < δ := by unfold δ; positivity
  have he : m * δ = 4 := mul_div_cancel₀ _ hmp.ne'
  have h : T * δ < D.r := by
    rw [div_lt_iff₀ hr] at hm
    unfold δ
    rw [← mul_div_assoc, div_lt_iff₀ hmp, mul_comm D.r]
    exact hm
  refine ⟨m, δ, hd, (le_mul_of_one_le_left hd.le ht.le).trans h.le, he, ?_⟩
  calc
    _ = (m * δ * (D.K * D.C + 1) + 2) * δ := by ring
    _ ≤ D.r := by rw [he]; exact h.le

private theorem segment_bound (v : G) (n m : ℕ) (hn : 0 < n)
    (h : m * L (v ^ n) + n * L v ≤ D.r) : (↑(n * m) : ℝ) * L v ≤ 1 := by
  apply D.escape
  intro j hj
  have he : v ^ j = (v ^ n) ^ (j / n) * v ^ (j % n) := by
    rw [← pow_mul, ← pow_add, Nat.div_add_mod]
  rw [he]
  apply (L.mul _ _).trans
  apply le_trans _ h
  apply add_le_add
  · exact (length_pow L.one L.mul _ _).trans
      (mul_le_mul_of_nonneg_right (Nat.cast_le.mpr (Nat.div_le_of_le_mul hj)) (L.nonneg _))
  · exact (length_pow L.one L.mul _ _).trans
      (mul_le_mul_of_nonneg_right (Nat.cast_le.mpr (Nat.mod_lt _ hn).le) (L.nonneg _))

private theorem end_error {x a : G} {n : ℕ} {δ : ℝ}
    (hd : δ ≤ D.r) (hx : n * L x ≤ δ) (ha : n * L a ≤ δ)
    (he : L (x ^ n * a ^ n) ≤ δ * δ) :
    L ((x * a) ^ n) ≤ (D.K * D.C + 1) * δ * δ := by
  have hw : 0 ≤ δ := (mul_nonneg (Nat.cast_nonneg n) (L.nonneg x)).trans hx
  have hm := mul_le_mul_of_nonneg_left hx (mul_nonneg (mul_pos D.kpos D.cpos).le hw)
  calc
    _ = L (((x * a) ^ n * (x ^ n * a ^ n)⁻¹) * (x ^ n * a ^ n)) := by rw [inv_mul_cancel_right]
    _ ≤ _ := L.mul _ _
    _ ≤ n * (D.K * (D.C * δ * L x)) + δ * δ :=
      add_le_add (D.product_power x a n hd hx ha) he
    _ ≤ (D.K * D.C + 1) * δ * δ := by linarith

/-- If the endpoint nearly cancels, multiplying by the correction makes the
representative strictly shorter. -/
theorem shorter {m n : ℕ} {δ : ℝ} (hd : δ ≤ D.r) (hm : m * δ = 4)
    (he : m * ((D.K * D.C + 1) * δ * δ) + 2 * δ ≤ D.r)
    {x a : G} (hn : 0 < n) (hl : δ / 2 ≤ n * L x)
    (hx : n * L x ≤ δ) (ha : n * L a ≤ δ) (hc : L (x ^ n * a ^ n) ≤ δ * δ) :
    L (x * a) < L x := by
  have h1 := mul_le_mul_of_nonneg_left (D.end_error hd hx ha hc) (Nat.cast_nonneg m)
  have h2 := mul_le_mul_of_nonneg_left (L.mul x a) (Nat.cast_nonneg n)
  have h3 := D.segment_bound (x * a) n m hn (by linarith)
  by_contra! h
  have ht := mul_le_mul_of_nonneg_left h (Nat.cast_nonneg (α := ℝ) (n * m))
  have hb := mul_le_mul_of_nonneg_left hl (Nat.cast_nonneg m)
  push_cast at h3 ht
  linarith

end Flat.Control

end TopologyByExample.OpenProblems.Solutions.TbeOp0322

end
end _Consolidated_013

-- Source: TbeOp1090/TodDensity.lean
section _Consolidated_014

/-!
# A theorem of Todorčević on `𝔟 = ℵ₁`, from the jump lemma

We prove `TodorcevicLemma` from the jump lemma `JumpProp`: if some family of functions `ℕ → ℕ`
indexed by `ω₁` is unbounded modulo finite sets, there is `T : ω₁ → 2^{ω₁}` such that every
uncountable `A ⊆ ω₁` has a countable subset `D` whose image under `T` meets every basic open set
of `2^{ω₁}` with support above some `δ`.

The family is first replaced by a chain `F` (`IsTodChain`), and `T α γ` (for `α < γ`) is the
colour of the pair `(F α, F γ)`, read off from the oscillation of `F α` over `F γ`. If the
conclusion failed for `A`, a basic open set `box s v` witnessing the failure for `A ∩ [0, α]`
can be chosen for each `α`, giving an uncountable interleaved family of points of `A` and finite
sets above them. Since the oscillations realise every tuple `b + r + 1`
(`TodDensity.exists_osc_eq`), the colours realise every pattern, a contradiction.

## Main results

* `TodDensity.exists_pre_injective`: separating the members of the tuples by fixed prefixes;
* `TodDensity.exists_colour_eq`: the colours realise every pattern;
* `todorcevicLemma_of_jumpProp`: `JumpProp → TodorcevicLemma`.

## References

* A. Dow and K. P. Hart, *Compact spaces with a ℙ-diagonal*, Indag. Math. 27 (2016) 721–726,
  for the statement, which they attribute to S. Todorčević, *Partition Problems in Topology*,
  Contemp. Math. 84, AMS, 1989, Theorem 1.3. That book was not consulted.
* L. Fontanella and B. Veličković, arXiv:1110.0614, §4, for the oscillation method used here.
  The step from nodes to oscillations is proved here by a different argument (a jump lemma) from
  the one given there.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1090

namespace TodDensity

/-- Uncountably many of the tuples `F (s ξ ·)` have the same prefixes of a fixed length `K`, and
these prefixes are pairwise distinct. -/
theorem exists_pre_injective {F : OmegaOne → ℕ → ℕ} (hF : IsTodChain F) {n : ℕ}
    {Ξ : Set OmegaOne} (hΞ : ¬ Ξ.Countable) (s : OmegaOne → Fin n → OmegaOne)
    (hs : ∀ ξ ∈ Ξ, StrictMono (s ξ)) :
    ∃ K : ℕ, ∃ ρ : Fin n → List ℕ, Function.Injective ρ ∧ ∃ Ξ' ⊆ Ξ, ¬ Ξ'.Countable ∧
      ∀ ξ ∈ Ξ', ∀ j, pre (F (s ξ j)) K = ρ j := by
  classical
  have hK : ∀ ξ ∈ Ξ, ∃ K, Function.Injective fun j ↦ pre (F (s ξ j)) K := by
    intro ξ hξ
    have : ∀ p : Fin n × Fin n, ∃ k, p.1 ≠ p.2 → F (s ξ p.1) k ≠ F (s ξ p.2) k := fun p ↦ by
      by_cases h : p.1 = p.2
      · exact ⟨0, fun h' ↦ absurd h h'⟩
      · have : F (s ξ p.1) ≠ F (s ξ p.2) := fun he ↦
          h ((hs ξ hξ).injective (hF.injective he))
        obtain ⟨k, hk⟩ := Function.ne_iff.1 this
        exact ⟨k, fun _ ↦ hk⟩
    choose k hk using this
    refine ⟨Finset.univ.sup fun p ↦ k p + 1, fun j j' he ↦ ?_⟩
    by_contra hne
    have hlt : k (j, j') < Finset.univ.sup fun p ↦ k p + 1 :=
      Nat.lt_of_succ_le (Finset.le_sup (f := fun p ↦ k p + 1) (Finset.mem_univ (j, j')))
    have hext := extends_pre_self (F (s ξ j)) (Finset.univ.sup fun p ↦ k p + 1)
    simp only at he
    rw [he] at hext
    exact hk (j, j') hne (extends_pre_iff.1 hext _ hlt)
  choose! K hK using hK
  obtain ⟨ξ₀, hξ₀, hfib⟩ := exists_not_countable_fiber hΞ fun ξ ↦
    (K ξ, fun j ↦ pre (F (s ξ j)) (K ξ))
  refine ⟨K ξ₀, fun j ↦ pre (F (s ξ₀ j)) (K ξ₀), hK ξ₀ hξ₀, _, sep_subset _ _, hfib, ?_⟩
  intro ξ hξ j
  obtain ⟨h1, h2⟩ := Prod.mk.inj hξ.2
  have := congrFun h2 j
  rwa [h1] at this

/-- **The colours realise every pattern**: for every `w`, some `η < ξ` in the family have the
colour of `(F (a η), F (s ξ j))` equal to `w j` for every `j`. -/
theorem exists_colour_eq (hJ : JumpProp) {F : OmegaOne → ℕ → ℕ} (hF : IsTodChain F) {n : ℕ}
    {Ξ : Set OmegaOne} (hΞ : ¬ Ξ.Countable) (a : OmegaOne → OmegaOne)
    (s : OmegaOne → Fin n → OmegaOne) (hs : ∀ ξ ∈ Ξ, StrictMono (s ξ))
    (has : ∀ ξ ∈ Ξ, ∀ j, a ξ < s ξ j)
    (hint : ∀ η ∈ Ξ, ∀ ξ ∈ Ξ, η < ξ → a η < a ξ ∧ ∀ j, s η j < a ξ) (w : Fin n → Bool) :
    ∃ η ∈ Ξ, ∃ ξ ∈ Ξ, η < ξ ∧ ∀ j, colour (F (a η)) (F (s ξ j)) = w j := by
  classical
  obtain ⟨K, ρ, hρ, Ξ', hΞ'Ξ, hΞ', hpre⟩ := exists_pre_injective hF hΞ s hs
  obtain ⟨b, hb⟩ := exists_osc_eq hJ hF hΞ' a s (fun ξ hξ ↦ (hs ξ (hΞ'Ξ hξ)).monotone)
    (fun ξ hξ ↦ has ξ (hΞ'Ξ hξ)) (fun η hη ξ hξ ↦ hint η (hΞ'Ξ hη) ξ (hΞ'Ξ hξ))
  set S : Finset (List ℕ) := (Finset.univ.filter fun j ↦ w j = true).image ρ
  set i := Nat.pair (Encodable.encode (K, S)) (Finset.univ.sup b)
  have hbi : ∀ j, b j < 2 ^ i := fun j ↦
    (Finset.le_sup (f := b) (Finset.mem_univ j)).trans_lt
      ((Nat.right_le_pair _ _).trans_lt Nat.lt_two_pow_self)
  obtain ⟨η, hη, ξ, hξ, hηξ, hosc⟩ := hb (2 ^ i - 1)
  refine ⟨η, hΞ'Ξ hη, ξ, hΞ'Ξ hξ, hηξ, fun j ↦ ?_⟩
  have h1 : 1 ≤ 2 ^ i := Nat.one_le_two_pow
  have key : osc (F (a η)) (F (s ξ j)) = b j + 2 ^ i := by rw [hosc j]; omega
  rw [colour_eq (hbi j) key, hpre ξ hξ j]
  cases hw : w j <;> simp [S, hρ.eq_iff, hw]

/-- A recursion on `ω₁` with countable look-back: for every `R` there is `ξ` with
`R β (ξ β) ≤ ξ α` whenever `β < α`. -/
theorem exists_omegaOne_rec_bound (R : OmegaOne → OmegaOne → OmegaOne) :
    ∃ ξ : OmegaOne → OmegaOne, ∀ α β, β < α → R β (ξ β) ≤ ξ α := by
  have hb : ∀ s : Set OmegaOne, s.Countable → ∃ b, ∀ a ∈ s, a ≤ b :=
    fun s hs ↦ OmegaOne.bddAbove_of_countable hs
  choose! bnd hbnd using hb
  let ξ : OmegaOne → OmegaOne := (wellFounded_lt (α := OmegaOne)).fix
    (fun α rec ↦ bnd (range fun b : Iio α ↦ R b (rec b b.property)))
  refine ⟨ξ, fun α β hβ ↦ ?_⟩
  have hξ : ξ α = bnd (range fun b : Iio α ↦ R b (ξ b)) :=
    WellFounded.fix_eq _ _ _
  have := (OmegaOne.countable_Iio α).to_subtype
  rw [hξ]
  exact hbnd _ (countable_range _) _ ⟨⟨β, hβ⟩, rfl⟩

end TodDensity

open TodDensity in
/-- **The statement Dow and Hart attribute to Todorčević** (for `𝔟 = ℵ₁`, two-valued form), from
the jump lemma: if some `ω₁`-family of functions `ℕ → ℕ` is unbounded modulo finite sets, there is
`T : ω₁ → 2^{ω₁}` such that for every uncountable `A ⊆ ω₁`, some countable `D ⊆ A` has image
meeting every basic open set of `2^{ω₁}` with support above some `δ`. -/
theorem todorcevicLemma_of_jumpProp (hJ : JumpProp) : TodorcevicLemma := by
  classical
  rintro ⟨F₀, hF₀⟩
  obtain ⟨F, hF⟩ := exists_isTodChain F₀ hF₀
  set T : OmegaOne → OmegaOne → Bool := fun α γ ↦ if α < γ then colour (F α) (F γ) else false
  refine ⟨T, fun A hA ↦ ?_⟩
  by_contra hbad
  -- For each `x`, a basic open set above `x` missed by `T` on `A ∩ [0, x]`.
  have hbad' : ∀ x : OmegaOne, ∃ S : Finset OmegaOne, ∃ V : OmegaOne → Bool,
      (∀ γ ∈ S, x < γ) ∧ ∀ α ∈ A, α ≤ x → T α ∉ box S V := by
    intro x
    by_contra hx
    push Not at hx
    obtain ⟨δ, hδ⟩ := exists_gt x
    refine hbad ⟨A ∩ Iic x, inter_subset_left, (OmegaOne.countable_Iic x).mono inter_subset_right,
      δ, fun S V hS ↦ ?_⟩
    obtain ⟨α, hαA, hαx, hαT⟩ := hx S V fun γ hγ ↦ hδ.trans_le (hS γ hγ)
    exact ⟨α, ⟨hαA, hαx⟩, hαT⟩
  choose S V hS hSV using hbad'
  -- An interleaved `ω₁`-sequence of points of `A`.
  have hpA : ∀ x, ∃ y ∈ A, x ≤ y := by
    intro x
    by_contra h
    push Not at h
    exact hA ((OmegaOne.countable_Iio x).mono fun y hy ↦ h y hy)
  choose pA hpAA hpAle using hpA
  have hub : ∀ x, ∃ u, ∀ γ ∈ insert (pA x) (S (pA x) : Set OmegaOne), γ < u := fun x ↦
    exists_forall_lt_of_countable ((S (pA x)).finite_toSet.insert _).countable
  choose ub hub using hub
  obtain ⟨ζ, hζ⟩ := exists_omegaOne_rec_bound fun _ x ↦ ub x
  set a : OmegaOne → OmegaOne := fun ξ ↦ pA (ζ ξ)
  have haA : ∀ ξ, a ξ ∈ A := fun ξ ↦ hpAA _
  have hlt : ∀ η ξ, η < ξ → ∀ γ ∈ insert (a η) (S (a η) : Set OmegaOne), γ < a ξ :=
    fun η ξ h γ hγ ↦ ((hub (ζ η) γ hγ).trans_le (hζ ξ η h)).trans_le (hpAle _)
  -- Fixing the size of `S (a ξ)` and the pattern of `V (a ξ)` on it.
  obtain ⟨ξ₀, -, hfib₁⟩ := exists_not_countable_fiber not_countable_univ fun ξ ↦ (S (a ξ)).card
  set n := (S (a ξ₀)).card
  set Ξ₁ := {ξ ∈ univ | (S (a ξ)).card = n}
  set s : OmegaOne → Fin n → OmegaOne := fun ξ j ↦
    if h : (S (a ξ)).card = n then (S (a ξ)).orderEmbOfFin h j else a ξ
  have hs_eq : ∀ ξ (h : (S (a ξ)).card = n) j, s ξ j = (S (a ξ)).orderEmbOfFin h j :=
    fun ξ h j ↦ by simp only [s, h, ↓reduceDIte]
  obtain ⟨ξ₁, -, hfib₂⟩ := exists_not_countable_fiber hfib₁ fun ξ (j : Fin n) ↦ V (a ξ) (s ξ j)
  set Ξ₂ := {ξ ∈ Ξ₁ | (fun j ↦ V (a ξ) (s ξ j)) = fun j ↦ V (a ξ₁) (s ξ₁ j)}
  have hcard : ∀ ξ ∈ Ξ₂, (S (a ξ)).card = n := fun ξ hξ ↦ hξ.1.2
  have hsmem : ∀ ξ ∈ Ξ₂, ∀ j, s ξ j ∈ S (a ξ) := fun ξ hξ j ↦ by
    rw [hs_eq ξ (hcard ξ hξ)]
    exact Finset.orderEmbOfFin_mem _ _ _
  obtain ⟨η, hη, ξ, hξ, hηξ, hcol⟩ := exists_colour_eq hJ hF hfib₂ a s
    (fun ξ hξ ↦ by
      intro j j' h
      rw [hs_eq ξ (hcard ξ hξ), hs_eq ξ (hcard ξ hξ)]
      exact ((S (a ξ)).orderEmbOfFin (hcard ξ hξ)).strictMono h)
    (fun ξ hξ j ↦ hS _ _ (hsmem ξ hξ j))
    (fun η _ ξ _ h ↦ ⟨hlt η ξ h _ (mem_insert _ _),
      fun j ↦ hlt η ξ h _ (mem_insert_of_mem _ (Finset.mem_coe.2 (hsmem η ‹_› j)))⟩)
    fun j ↦ V (a ξ₁) (s ξ₁ j)
  refine hSV (a ξ) (a η) (haA η) (hlt η ξ hηξ _ (mem_insert _ _)).le fun γ hγ ↦ ?_
  have : γ ∈ Set.range ((S (a ξ)).orderEmbOfFin (hcard ξ hξ)) := by
    rw [Finset.range_orderEmbOfFin]
    exact hγ
  obtain ⟨j, rfl⟩ := this
  rw [← hs_eq ξ (hcard ξ hξ) j]
  have hlt' : a η < s ξ j := (hlt η ξ hηξ _ (mem_insert _ _)).trans (hS _ _ (hsmem ξ hξ j))
  simp only [T, hlt', ↓reduceIte, hcol j]
  exact (congrFun hξ.2 j).symm

end TopologyByExample.OpenProblems.Solutions.TbeOp1090

end
end _Consolidated_014

-- Source: TbeOp2656/Orbit.lean
section _Consolidated_015

/-!
# The topology of the orbit and the maps on its kernel

Use the topology induced from the orbit of zero. Left translations are continuous
by the denominator identities. The labels give a surjective homomorphism with dense
nonabelian kernel. Coding all continuous maps on this kernel now yields rigidity.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Cardinal Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2656

open TopologicalSpace RecentProgress3Part1

/-- Data from the orbit construction needed for all the applications. -/
structure Strong {G : Type} [Group G] [TopologicalSpace G] (ε : G →* Label × Label) : Prop where
  left : IsLeftTopologicalGroup G
  onto : Function.Surjective ε
  dense : Dense (ε.ker : Set G)
  noncomm : ∃ a b : ε.ker, a * b ≠ b * a
  rigid : ∀ f : ε.ker → G, Continuous f →
    ∃ a : G, (∀ x, f x = a) ∨ (∀ x, f x = a * x.val)

/-- The label homomorphism on the final subgroup. -/
def label : orbitGroup →* Label × Label :=
  (MonoidHom.snd _ _).comp orbitGroup.subtype

/-- A generator supplied by a request. -/
def generator (i : Index) : orbitGroup := ⟨(moves i).1, mem_groupAt _ (mem_univ _)⟩

theorem window_exists {U : Set Plane} (ho : IsOpen U) (hn : U.Nonempty) :
    ∃ w : Window, w.val.val ⊆ U := by
  obtain ⟨x, hx⟩ := hn
  obtain ⟨s, hs, hxs, hsub⟩ :=
    (isBasis_countableBasis Plane).exists_subset_of_mem_open hx ho
  exact ⟨⟨⟨s, hs⟩, x, hxs⟩, hsub⟩

theorem generator_spec {i : Index} {w : Window} {d : Label × Label} {b : ℝ}
    (hi : request i = .inr (w, d, b)) :
    pt (generator i) ∈ w.val.val ∧ label (generator i) = d ∧ generator i ≠ 1 ∧
      ∀ j < i, generator j ≠ 1 → generator i * generator j ≠ generator j * generator i := by
  have h := (moves_spec i).2
  rw [hi] at h
  refine ⟨h.1, h.2.1, fun he ↦ h.2.2.1 (congrArg Subtype.val he), ?_⟩
  intro j hj hne he
  exact h.2.2.2 _ (mem_groupAt moves hj) (fun e ↦ hne (Subtype.ext e))
    (congrArg Subtype.val he)

theorem label_onto : Function.Surjective label := by
  intro d
  obtain ⟨w, -⟩ := window_exists isOpen_univ univ_nonempty
  obtain ⟨i, hi⟩ := request.surjective (.inr (w, d, 0))
  exact ⟨generator i, (generator_spec hi).2.1⟩

theorem label_noncomm : ∃ a b : label.ker, a * b ≠ b * a := by
  obtain ⟨w, -⟩ := window_exists isOpen_univ univ_nonempty
  obtain ⟨i, hi⟩ := request.surjective (.inr (w, 1, 0))
  obtain ⟨j, hj⟩ := request.surjective (.inr (w, 1, 1))
  have hne : i ≠ j := by
    intro he
    rw [he, hj] at hi
    exact one_ne_zero (Prod.mk.inj (Prod.mk.inj (Sum.inr.inj hi)).2).2
  have hi' := generator_spec hi
  have hj' := generator_spec hj
  refine ⟨⟨_, hi'.2.1⟩, ⟨_, hj'.2.1⟩, ?_⟩
  intro he
  have hc : generator i * generator j = generator j * generator i := congrArg Subtype.val he
  rcases lt_or_gt_of_ne hne with hij | hji
  · exact hj'.2.2.2 i hij hi'.2.2.1 hc.symm
  · exact hi'.2.2.2 j hji hj'.2.2.1 hc

/-- The label kernel has dense orbit even in the plane. -/
theorem dense_kernel_orbit :
    Dense ((fun a : orbitGroup ↦ pt a) '' (label.ker : Set orbitGroup)) := by
  apply dense_iff_inter_open.mpr
  intro U ho hn
  obtain ⟨w, hw⟩ := window_exists ho hn
  obtain ⟨i, hi⟩ := request.surjective (.inr (w, 1, 0))
  have h := generator_spec hi
  exact ⟨_, hw h.1, generator i, h.2.1, rfl⟩

/-- The orbit topology on the final subgroup. -/
abbrev orbitTopology : TopologicalSpace orbitGroup :=
  induced (fun a : orbitGroup ↦ pt a) inferInstance

attribute [local instance] orbitTopology

/-- Realize the subgroup with the topology given by its orbit in the complex plane. -/
theorem strong_label
    (he : IsEmbedding (fun a : orbitGroup ↦ pt a)) : Strong label := by
  let e : orbitGroup → Plane := fun a ↦ pt a
  change IsEmbedding e at he
  have h := orbit_valid.1
  refine ⟨?_, label_onto,
    he.toIsInducing.dense_iff.mpr (fun x ↦ dense_kernel_orbit (e x)), label_noncomm, ?_⟩
  · intro g
    apply he.toIsInducing.continuous_iff.mpr
    have heq : e ∘ (fun x ↦ g * x) = act g ∘ e := by
      funext x
      exact h.pt_mul x.property g
    rw [heq]
    exact continuous_iff_continuousAt.mpr fun x ↦
      (continuousAt_act g (h.den_pt g.property x.property)).comp (f := e) (x := x)
        he.continuous.continuousAt
  intro f hf
  have hei : IsInducing (e ∘ (Subtype.val : label.ker → orbitGroup)) :=
    he.toIsInducing.comp IsEmbedding.subtypeVal.toIsInducing
  obtain ⟨c, hc⟩ := exists_code hei (he.continuous.comp hf)
  have hr : Represents c orbitGroup := by
    intro g hg hg'
    let x : label.ker := ⟨⟨g, hg⟩, hg'⟩
    exact ⟨f x, (f x).property, hc x⟩
  obtain ⟨⟨a, b⟩, ha⟩ := resolved c hr
  have hfa (x : label.ker) : e (f x) = formula (a, b) (e x.val) :=
    (hc x).read_eq.symm.trans (ha x.val x.val.property x.property)
  refine ⟨a, ?_⟩
  cases b
  · exact Or.inl (fun x ↦ he.injective (hfa x))
  · exact Or.inr (fun x ↦ he.injective ((hfa x).trans (h.pt_mul x.val.property a).symm))

theorem exists_strong : ∃ (G : Type) (_ : Group G) (_ : TopologicalSpace G)
    (ε : G →* Label × Label), T35Space G ∧ Strong ε := by
  let e : orbitGroup → Plane := fun a ↦ pt a
  have he : IsEmbedding e := .induced orbit_valid.1.injective
  exact ⟨orbitGroup, inferInstance, inferInstance, label, he.t35Space, strong_label he⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp2656

end
end _Consolidated_015

-- Source: TbeOp0322/Flat.lean
section _Consolidated_016

/-!
# A flat inner automorphism of a connected group

If the centralizer is not open, choose shortest representatives in cosets
approaching the identity. Long powers in a fixed compact neighborhood have a
limiting endpoint. Flatness produces roots of the endpoint in the centralizer,
and each sufficiently close representative is shortened by one of these roots.
Thus the centralizer is open. Connectedness finishes the proof.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0322

open Function Topology Set Filter

open scoped Pointwise

variable {G : Type} [Group G] [TopologicalSpace G] [IsTopologicalGroup G] [T2Space G]

namespace Flat.Control

variable {L : EscapeLength G} (D : Control L)

private def shortest (L : EscapeLength G) (z : G) : Set G :=
  {x | x ≠ 1 ∧ ∀ a : G, Commute z a → L x ≤ L (x * a)}

include D in
private theorem shortest_freq {z : G} (hz : {x | Commute z x} ∉ 𝓝 (1 : G)) :
    NeBot (𝓝[shortest L z] (1 : G)) := by
  rw [nhdsWithin_neBot]
  intro W hw
  obtain ⟨ε, hε, hW⟩ := L.small W hw
  have hn : {x | L x < min ε D.r} ∈ 𝓝 (1 : G) :=
    (isOpen_lt L.continuous continuous_const).mem_nhds
      (show L 1 < min ε D.r by rw [L.one]; exact lt_min hε D.rpos)
  obtain ⟨x, hx, he⟩ : ∃ x, L x < min ε D.r ∧ ¬ Commute z x := by
    by_contra! he
    exact hz (mem_of_superset hn fun x hx ↦ he x hx)
  let A := {y : G | Commute z (x⁻¹ * y)}
  have hA : IsClosed A := isClosed_eq
    (continuous_const.mul (continuous_const.mul continuous_id))
    ((continuous_const.mul continuous_id).mul continuous_const)
  have hx' : x ∈ {y | L y ≤ D.r} ∩ A := by
    exact ⟨(lt_min_iff.mp hx).2.le, by simp [A]⟩
  obtain ⟨y, ⟨hy, hc⟩, hmin⟩ := (D.compact.inter_right hA).exists_isMinOn
    ⟨x, hx'⟩ L.continuous.continuousOn
  refine ⟨y, hW y ((hmin hx').trans_lt (lt_min_iff.mp hx).1), ?_, ?_⟩
  · intro e
    subst y
    have hi : Commute z x⁻¹ := by simpa [A] using hc
    exact he (by simpa only [inv_inv] using hi.inv_right)
  · intro a ha
    by_cases ht : L (y * a) ≤ D.r
    · have hi : Commute z (x⁻¹ * y) := hc
      exact hmin ⟨ht, show Commute z (x⁻¹ * (y * a)) from
        by rw [← mul_assoc]; exact hi.mul_right ha⟩
    exact le_trans hy (le_of_not_ge ht)

include D in
private theorem commute_nhds (z : G) (hz : FlatAt L z) :
    {x | Commute z x} ∈ 𝓝 (1 : G) := by
  by_contra he
  have := D.shortest_freq he
  let U := Ultrafilter.of (𝓝[shortest L z] (1 : G))
  have hu : (U : Filter G) ≤ 𝓝 1 := (Ultrafilter.of_le _).trans nhdsWithin_le_nhds
  have hf : shortest L z ∈ (U : Filter G) := Ultrafilter.of_le _ self_mem_nhdsWithin
  obtain ⟨m, δ, hd, hr, hm, hs⟩ := D.scale
  let N (x : G) := ⌊δ / L x⌋₊
  have hN (x : G) : N x * L x ≤ δ := by
    by_cases hx : x = 1
    · simpa only [hx, L.one, mul_zero] using hd.le
    exact (le_div_iff₀ (L.pos x hx)).mp (Nat.floor_le (div_nonneg hd.le (L.nonneg x)))
  obtain ⟨b, hb, hroot⟩ := D.limit_roots hu hz hr hN
  have hsmall : ∀ᶠ x in (U : Filter G), L x < δ / 2 :=
    hu ((isOpen_lt L.continuous continuous_const).mem_nhds
      (show L 1 < δ / 2 by rw [L.one]; exact half_pos hd))
  have hbound : ∀ᶠ x in (U : Filter G), L (x ^ N x * b⁻¹) < δ * δ := by
    have hlim := L.continuous.continuousAt.tendsto.comp (hb.mul_const b⁻¹)
    exact hlim.eventually (gt_mem_nhds (by simpa [L.one] using mul_pos hd hd))
  obtain ⟨x, ⟨hne, hmin⟩, hx, hclose⟩ :=
    ((eventually_mem_set.mpr hf).and (hsmall.and hbound)).exists
  have hx' := L.pos x hne
  have hn : 0 < N x := Nat.floor_pos.mpr ((le_div_iff₀ hx').mpr (by linarith))
  have hl : δ / 2 ≤ N x * L x := by
    have ht : δ < ((N x : ℝ) + 1) * L x :=
      (div_lt_iff₀ hx').mp (Nat.lt_floor_add_one _)
    linarith
  obtain ⟨a, ha, ha', heq⟩ := hroot (N x) hn
  exact (hmin a⁻¹ ha.inv_right).not_gt (D.shorter hr hm hs hn hl (hN x)
    (by rwa [L.inv]) (by rw [inv_pow, heq]; exact hclose.le))

end Flat.Control

/-- A flat inner automorphism is trivial in a connected locally compact group
equipped with an escape length and a quadratic commutator estimate. -/
theorem central_of_flat [LocallyCompactSpace G] [ConnectedSpace G]
    (L : EscapeLength G) (h : CommBound L) (z : G) (hz : FlatAt L z) :
    ∀ x, z * x = x * z := by
  obtain ⟨D⟩ := Flat.control L h
  let H := Subgroup.centralizer ({z} : Set G)
  have hn : (H : Set G) ∈ 𝓝 (1 : G) := mem_of_superset (D.commute_nhds z hz)
    fun x hx ↦ Subgroup.mem_centralizer_iff.mpr fun y hy ↦ by
      rw [Set.mem_singleton_iff.mp hy]
      exact hx
  have ho := H.isOpen_of_mem_nhds hn
  have he := (isClopen_iff.mp ⟨H.isClosed_of_isOpen ho, ho⟩).resolve_left
    (Set.Nonempty.ne_empty ⟨1, H.one_mem⟩)
  intro x
  have hx : x ∈ H := Set.eq_univ_iff_forall.mp he x
  exact Subgroup.mem_centralizer_iff.mp hx z rfl

end TopologyByExample.OpenProblems.Solutions.TbeOp0322

end
end _Consolidated_016

-- Source: TbeOp1090.lean
section _Consolidated_017

/-!
# Compact spaces with a `ℙ`-diagonal are metrizable

Problem TBE-OP-1090 asks whether a compact Hausdorff space `K` is metrizable when the complement
of the diagonal in `K × K` is covered by compact sets `A f`, `f : ℕ → ℕ`, monotone for the
pointwise order (a *`ℙ`-diagonal*). A. Dow and K. P. Hart (*Compact spaces with a ℙ-diagonal*,
Indag. Math. 27 (2016) 721–726) proved that it is.

`proved` is the main proof. It does not follow Dow and Hart, but a shorter, case-free argument:
a compact Hausdorff space with a `ℙ`-diagonal has no free sequence of length `ω₁`
(`NoFreeSequence.lean`), hence is countably tight by Arhangel'skiĭ's theorem, hence metrizable by
the theorem of Cascales, Orihuela and Tkachuk for countably tight spaces (`CountablyTight.lean`).
The argument for the first step was suggested by the abstract of D. Guerrero Sánchez's paper
*Spaces with an M-diagonal* (RACSAM 114 (2020)) and by his 2024 talk slides on it; the paper's
proof was not read. The argument was sketched from that idea with the help of OpenAI Codex and
then checked and formalized; it is not claimed as new, and we have not checked whether it
coincides with a published one.

`proved_dowHart` gives a second proof along Dow and Hart's published route: the reduction of Dow
and Guerrero Sánchez to a closed subset mapping onto `2^{ω₁}` (`FreeSequenceCube.lean`, with the
elementary submodel of the original replaced by an explicit countable closure, and using
Šapirovskiĭ's mapping theorem), Dow and Hart's covering lemma in three cases (`Cube.lean`,
`Cases.lean`), and, for the case `𝔡 > 𝔟 = ℵ₁`, the statement that Dow and Hart attribute to
Todorčević (*Partition Problems in Topology*, Theorem 1.3). That book was not consulted: the
statement is proved here (`TodBasic.lean`, `TodJump.lean`, `TodDensity*.lean`) by the oscillation
method as presented by L. Fontanella and B. Veličković (arXiv:1110.0614, §4), with the step from
nodes to oscillations proved by a different argument (a jump lemma) from the one given there.

`ConvergentFreeSequence.lean` is not used by either proof: it proves the case of the theorem of
Juhász and Szentmiklóssy on convergent free sequences in which no closed subspace maps onto
`2^{ω₁}`, which the original reduction of Dow and Guerrero Sánchez uses and the one here avoids.

## Main results

* `proved`: the catalogue statement.
* `todorcevicLemma`: a two-valued form of the statement Dow and Hart attribute to Todorčević.
* `proved_dowHart`: the catalogue statement along Dow and Hart's route.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1090

/-- **Dow and Hart (2016)**: every compact Hausdorff space with a `ℙ`-diagonal is metrizable. The
proof here goes through countable tightness rather than Dow and Hart's argument. -/
theorem proved :
    OpenProblems.RecentProgress3Part1.CompactOffDiagonalDominatedByIrrationalsMetrizable :=
  compactOffDiagonalDominatedByIrrationalsMetrizable

/-- A two-valued form of the statement that Dow and Hart use for `𝔟 = ℵ₁` and attribute to
Todorčević (*Partition Problems in Topology*, Theorem 1.3); the book was not consulted, and the
proof here is by the oscillation method. -/
theorem todorcevicLemma : TodorcevicLemma :=
  todorcevicLemma_of_jumpProp jumpProp

/-- The catalogue statement along Dow and Hart's original route. -/
theorem proved_dowHart :
    OpenProblems.RecentProgress3Part1.CompactOffDiagonalDominatedByIrrationalsMetrizable :=
  proved_of_reduction_of_todorcevic reductionToCantorCube todorcevicLemma

end TopologyByExample.OpenProblems.Solutions.TbeOp1090

end
end _Consolidated_017

-- Source: TbeOp2656/Obstruction.lean
section _Consolidated_018

/-!
# The obstruction from noncommuting homeomorphisms

For a uniquely homogeneous space, a quotient by left cosets has no effective
stabilizer. Right translations therefore descend too. When both translations are
continuous, all self-homeomorphisms must commute. This also treats a homeomorphism
to a semitopological group as a special case.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Cardinal Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2656

open RecentProgress3Part1

variable {G : Type} [Group G] [TopologicalSpace G]

/-- Left translation in a left-topological group. -/
def leftShift (h : IsLeftTopologicalGroup G) (a : G) : G ≃ₜ G :=
  ⟨Equiv.mulLeft a, h a, h a⁻¹⟩

theorem unique_of_left (h : IsLeftTopologicalGroup G)
    (hu : ∀ f : G ≃ₜ G, f 1 = 1 → ∀ x, f x = x) : IsUniquelyHomogeneous G := by
  have hl (f : G ≃ₜ G) (x : G) : f x = f 1 * x := by
    have hf := hu (f.trans (leftShift h (f 1)⁻¹)) (inv_mul_cancel _) x
    exact inv_mul_eq_iff_eq_mul.mp hf
  intro x y
  refine ⟨leftShift h (y / x), div_mul_cancel _ _, ?_⟩
  intro f hf
  have he : f 1 = y / x := by rw [← hf, hl f x, mul_div_cancel_right]
  exact Homeomorph.ext fun z ↦ (hl f z).trans (congrArg (· * z) he)

variable {ε : G →* Label × Label}

theorem Strong.ne_one (h : Strong ε) : ∃ a : ε.ker, a ≠ 1 := by
  obtain ⟨a, b, hne⟩ := h.noncomm
  exact ⟨a, fun he ↦ hne (by rw [he, one_mul, mul_one])⟩

theorem Strong.unique [T2Space G] (h : Strong ε) : IsUniquelyHomogeneous G := by
  apply unique_of_left h.left
  intro f hf
  obtain ⟨a, ha | ha⟩ :=
    h.rigid (fun x ↦ f x.val) (f.continuous.comp continuous_subtypeVal)
  · obtain ⟨b, hb⟩ := h.ne_one
    exact (hb (Subtype.ext (f.injective ((ha b).trans (ha 1).symm)))).elim
  · have he : a = 1 := (mul_one a).symm.trans ((ha 1).symm.trans hf)
    have hid : (f : G → G) = id := Continuous.ext_on h.dense f.continuous continuous_id
      fun x hx ↦ (ha ⟨x, hx⟩).trans (by rw [he, one_mul]; rfl)
    exact congrFun hid

variable {X P : Type} [TopologicalSpace X] [TopologicalSpace P] {q : P → X}

/-- Descend a continuous pair of inverse maps along a quotient. -/
theorem descend (hq : IsQuotientMap q) (u v : P → P)
    (hu : Continuous u) (hv : Continuous v)
    (hvu : ∀ x, v (u x) = x) (huv : ∀ x, u (v x) = x)
    (hqu : ∀ x y, q x = q y → q (u x) = q (u y))
    (hqv : ∀ x y, q x = q y → q (v x) = q (v y)) :
    ∃ f : X ≃ₜ X, ∀ x, f (q x) = q (u x) := by
  let s := Function.surjInv hq.surjective
  let U := q ∘ u ∘ s
  let V := q ∘ v ∘ s
  have hU (x : P) : U (q x) = q (u x) := hqu _ _ (Function.surjInv_eq _ _)
  have hV (x : P) : V (q x) = q (v x) := hqv _ _ (Function.surjInv_eq _ _)
  have h₁ : Function.LeftInverse V U := by
    intro x
    obtain ⟨x, rfl⟩ := hq.surjective x
    rw [hU, hV, hvu]
  have h₂ : Function.RightInverse V U := by
    intro x
    obtain ⟨x, rfl⟩ := hq.surjective x
    rw [hV, hU, huv]
  have hcu : Continuous U := hq.continuous_iff.mpr
    ((show U ∘ q = q ∘ u from funext hU).symm ▸ hq.continuous.comp hu)
  have hcv : Continuous V := hq.continuous_iff.mpr
    ((show V ∘ q = q ∘ v from funext hV).symm ▸ hq.continuous.comp hv)
  exact ⟨⟨⟨U, V, h₁, h₂⟩, hcu, hcv⟩, hU⟩

variable [Group P]

theorem quotient_commutes (hu : IsUniquelyHomogeneous X) (hp : IsSemitopologicalGroup P)
    (hq : IsQuotientMap q) (hl : ∀ a x y, q x = q y → q (a * x) = q (a * y))
    (f g : X ≃ₜ X) (z : X) : f (g z) = g (f z) := by
  choose L hL using fun a ↦ descend hq (fun x ↦ a * x) (fun x ↦ a⁻¹ * x)
    (hp.1 a) (hp.1 _) (inv_mul_cancel_left _) (mul_inv_cancel_left _) (hl a) (hl _)
  have htriv (a : P) (ha : q a = q 1) : L a = Homeomorph.refl X :=
    (hu (q 1) (q 1)).unique (by rw [hL, mul_one, ha]) rfl
  have hr (a x y : P) (he : q x = q y) : q (x * a) = q (y * a) := by
    have hxy : q (x⁻¹ * y) = q 1 := by
      rw [← hL, ← he, hL, inv_mul_cancel]
    have ht := htriv _ hxy
    calc
      q (x * a) = L x (L (x⁻¹ * y) (q a)) := by rw [ht, Homeomorph.refl_apply, id, hL]
      _ = q (y * a) := by rw [hL, hL, ← mul_assoc, mul_inv_cancel_left]
  choose R hR using fun a ↦ descend hq (fun x ↦ x * a) (fun x ↦ x * a⁻¹)
    (hp.2 a) (hp.2 _) (fun x ↦ mul_inv_cancel_right x a)
    (fun x ↦ inv_mul_cancel_right x a) (hr a) (hr _)
  obtain ⟨a, ha⟩ := hq.surjective (f (q 1))
  obtain ⟨b, hb⟩ := hq.surjective (g (q 1))
  have hf : f = L a := (hu (q 1) (f (q 1))).unique rfl (by rw [hL, mul_one, ha])
  have hg : g = R b := (hu (q 1) (g (q 1))).unique rfl (by rw [hR, one_mul, hb])
  obtain ⟨x, rfl⟩ := hq.surjective z
  rw [hf, hg, hR, hL, hL, hR, mul_assoc]

theorem Strong.no_quotient [T2Space G] (h : Strong ε) (hp : IsSemitopologicalGroup P)
    {q : P → G} (hq : IsQuotientMap q)
    (hl : ∀ a x y, q x = q y → q (a * x) = q (a * y)) : False := by
  obtain ⟨a, b, hne⟩ := h.noncomm
  have he := quotient_commutes h.unique hp hq hl (leftShift h.left a) (leftShift h.left b) 1
  change a.val * (b.val * 1) = b.val * (a.val * 1) at he
  rw [mul_one, mul_one] at he
  exact hne (Subtype.ext he)

/-- Problem 17.18 of Arhangel'skii and van Mill, TBE-OP-2656. -/
theorem uniquelyHomogeneous : TychonoffUniquelyHomogeneousNotHomeoSemitopologicalGroup := by
  obtain ⟨G, _, _, ε, hT, h⟩ := exists_strong
  refine ⟨G, inferInstance, inferInstance, hT, h.unique, ?_⟩
  rintro ⟨P, _, _, hp, ⟨e⟩⟩
  exact h.no_quotient hp e.symm.isQuotientMap
    (fun a x y he ↦ by rw [e.symm.injective he])

/-- The semitopological form of Problem 13.13, TBE-OP-2204, fails. -/
theorem notCoset : ¬ HomogeneousTychonoffCosetOfSemitopologicalGroup := by
  obtain ⟨G, _, _, ε, hT, h⟩ := exists_strong
  intro all
  obtain ⟨P, _, _, -, hp, H, q, -, hq, he⟩ :=
    all G inferInstance hT (fun x y ↦ (h.unique x y).exists)
  apply h.no_quotient hp hq
  intro a x y hxy
  rw [he, mul_inv_rev, mul_assoc, inv_mul_cancel_left]
  exact (he x y).mp hxy

end TopologyByExample.OpenProblems.Solutions.TbeOp2656

end
end _Consolidated_018

-- Source: TbeOp0322/Central.lean
section _Consolidated_019

/-!
# Centrality of the representation kernel

An element of a connected locally compact group invisible to continuous representations
in complex Banach algebras must be central. We use compact normal subgroups with NSS
quotients, then on each quotient test the first-order effect of conjugation. This is
the particular substitute needed here for the Lie-quotient and adjoint-representation
arguments of Stroppel, *Kernels of linear representations of Lie groups, locally compact
groups, and pro-Lie groups*, Corollary 3.5.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0322

open Function Topology Set Filter

variable {G H : Type} [Group G] [TopologicalSpace G] [Group H] [TopologicalSpace H]

/-- Invisibility is preserved by continuous homomorphisms. -/
theorem Invisible.map {z : G} (hz : Invisible z) (f : G →* H) (hf : Continuous f) :
    Invisible (f z) := fun D _ _ _ ρ hc => hz D (ρ.comp f) (hc.comp hf)

variable [IsTopologicalGroup G] [T2Space G] [LocallyCompactSpace G]

/-- In any connected locally compact Hausdorff group, each noncentral element can be detected
by some continuous homomorphism into a complex Banach algebra. -/
theorem central_of_invisible [ConnectedSpace G] (z : G) (hz : Invisible z) (x : G) :
    z * x = x * z := by
  by_contra h
  let U := ({(z * x)⁻¹ * (x * z)} : Set G)ᶜ
  have hU : U ∈ 𝓝 (1 : G) := isClosed_singleton.isOpen_compl.mem_nhds
    (fun he => h (inv_mul_eq_one.mp (mem_singleton_iff.mp he).symm))
  obtain ⟨N, hn, hc, hs, ht⟩ := exists_nss_kernel weighted U hU
  have : IsClosed (N : Set G) := hc.isClosed
  let q := QuotientGroup.mk' N
  have : ConnectedSpace (G ⧸ N) :=
    (QuotientGroup.mk'_surjective N).connectedSpace QuotientGroup.continuous_mk
  have hi : Invisible (q z) := hz.map q QuotientGroup.continuous_mk
  obtain ⟨L⟩ := exists_length weighted ht
  have htest := hasTests L
  have hb := commBound_of_tests L htest
  have hf := flat_of_invisible L hb htest _ hi
  have he := central_of_flat L hb _ hf (q x)
  rw [← map_mul, ← map_mul] at he
  exact hs (QuotientGroup.eq.mp he) rfl

/-- Positive Weyl relations in a locally compact minimal group force the fourth power
of the Weyl element to have relatively compact powers. -/
theorem compact_weyl_fourth (hG : IsMinimalGroup G) {x y : ℝ → G}
    (hcx : Continuous x) (hcy : Continuous y)
    (ha : ∀ s t, x (s + t) = x s * x t) (hb : ∀ s t, y (s + t) = y s * y t)
    (hmul : ∀ t : ℝ, 0 < t → weyl x y t * (weyl x y 1)⁻¹ * weyl x y t = weyl x y (t ^ 2)) :
    IsCompact (closure (Subgroup.zpowers (weyl x y 1 ^ 4) : Set G)) := by
  let K := Subgroup.connectedComponentOfOne G
  have : ConnectedSpace K := isConnected_iff_connectedSpace.mp isConnected_connectedComponent
  have : LocallyCompactSpace K := isClosed_connectedComponent.locallyCompactSpace
  have hK (f : ℝ → G) (hc : Continuous f) (h0 : f 0 = 1) (t : ℝ) : f t ∈ K :=
    (isConnected_range hc).isPreconnected.subset_connectedComponent
      (show (1 : G) ∈ range f from ⟨0, h0⟩) (mem_range_self t)
  let X := fun t => (⟨x t, hK x hcx (root_zero ha) t⟩ : K)
  let Y := fun t => (⟨y t, hK y hcy (root_zero hb) t⟩ : K)
  have hX : Continuous X := continuous_induced_rng.mpr hcx
  have hY : Continuous Y := continuous_induced_rng.mpr hcy
  have hi : Invisible (weyl X Y 1 ^ 4) := by
    intro D _ _ _ ρ hc
    exact kills_weyl_fourth hX hY (fun s t => Subtype.ext (ha s t))
      (fun s t => Subtype.ext (hb s t)) (fun t ht => Subtype.ext (hmul t ht)) ρ hc
  have he : (↑(weyl X Y 1 ^ 4) : G) = weyl x y 1 ^ 4 := by
    simp only [weyl, Subgroup.coe_pow, Subgroup.coe_mul, X, Y]
  rw [← he]
  refine compact_zpowers_of_central hG _ (weyl X Y 1 ^ 4).property ?_
  exact fun m hm => congrArg Subtype.val (central_of_invisible _ hi (⟨m, hm⟩ : K))

end TopologyByExample.OpenProblems.Solutions.TbeOp0322

end
end _Consolidated_019

-- Source: TbeOp2656/Powers.lean
section _Consolidated_020

/-!
# Maps from arbitrary powers of the kernel

A nonconstant one-coordinate slice has a fixed translation formula. Comparing values
at a noncommuting pair of kernel elements forces the same formula after changing
another coordinate. It extends to every tuple by finite changes and continuity.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Cardinal Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2656

open Function

variable {G : Type} [Group G] [TopologicalSpace G] {ε : G →* Label × Label}
    {I : Type}

theorem Strong.shape (h : Strong ε) {f : ε.ker → G} (hf : Continuous f) (s : ε.ker) :
    (∀ x : ε.ker, f (s * x) = f s) ∨ (∀ x : ε.ker, f (s * x) = f s * x.val) := by
  obtain ⟨a, ha | ha⟩ := h.rigid f hf
  · exact Or.inl fun x ↦ (ha _).trans (ha s).symm
  · exact Or.inr fun x ↦ by rw [ha, ha, Subgroup.coe_mul, mul_assoc]

/-- A translated row forces every row to be the same translation.
Only separate continuity is used. -/
theorem Strong.rows (h : Strong ε) {F : ε.ker → ε.ker → G}
    (h₁ : ∀ y, Continuous (fun x ↦ F x y)) (h₂ : ∀ x, Continuous (F x))
    {s : ε.ker} {A : G} (hs : ∀ x, F x s = A * x.val) (y x : ε.ker) :
    F x y = A * x.val := by
  obtain ⟨a, b, hne⟩ := h.noncomm
  have hn : a.val * b.val ≠ b.val * a.val := fun he ↦ hne (Subtype.ext he)
  have ha : a.val ≠ 1 := fun he ↦ hn (by rw [he, one_mul, mul_one])
  have hb : b.val ≠ 1 := fun he ↦ hn (by rw [he, one_mul, mul_one])
  have hab : a.val ≠ b.val := fun he ↦ hn (by rw [he])
  have hone : F 1 s = A := by rw [hs, Subgroup.coe_one, mul_one]
  have row (t : ε.ker) :
      (∀ z, F z t = F 1 t) ∨ (∀ z, F z t = F 1 t * z.val) := by
    simpa only [one_mul] using h.shape (h₁ t) 1
  have hcol (u : ε.ker) : F 1 u = A := by
    rcases h.shape (h₂ 1) s with hc | hc
    · simpa only [mul_inv_cancel_left, hone] using hc (s⁻¹ * u)
    exfalso
    have e : F 1 (s * b) = A * b.val := by rw [hc, hone]
    rcases row (s * b) with hr | hr <;> rcases h.shape (h₂ a) s with hd | hd
    · exact hab (mul_left_cancel (by rw [← hs, ← hd b, hr, e] : A * a.val = A * b.val))
    · have he := hd b
      rw [hr, e, hs, mul_assoc] at he
      exact ha (mul_right_cancel ((mul_left_cancel he).symm.trans (one_mul _).symm))
    · have he := hr a
      rw [hd, hs, e, mul_assoc] at he
      exact hb (mul_right_cancel ((mul_left_cancel he).symm.trans (one_mul _).symm))
    · have he := hd b
      rw [hr, e, hs, mul_assoc, mul_assoc] at he
      exact hn (mul_left_cancel he.symm)
  have hcol' (u : ε.ker) : F a u = A * a.val := by
    rcases h.shape (h₂ a) s with hc | hc
    · simpa only [mul_inv_cancel_left, hs] using hc (s⁻¹ * u)
    exfalso
    have he := hc b
    rw [hs, mul_assoc] at he
    rcases row (s * b) with hr | hr
    · rw [hr, hcol] at he
      have he' : a.val * b.val = 1 :=
        mul_left_cancel (he.symm.trans (mul_one _).symm)
      exact hn (by rw [he', eq_inv_of_mul_eq_one_left he', mul_inv_cancel])
    · rw [hr, hcol] at he
      exact hb (mul_left_cancel ((mul_left_cancel he).symm.trans (mul_one _).symm))
  rcases row y with hr | hr
  · have he := hr a
    rw [hcol', hcol] at he
    exact (ha (mul_left_cancel (he.trans (mul_one _).symm))).elim
  · rw [hr, hcol]

section Updates


omit [Group G] in
/-- Agreement after a single coordinate change propagates to all finite changes,
which approximate arbitrary tuples in the product topology. -/
theorem eq_of_updates [DecidableEq I] {N : Type} [TopologicalSpace N] [T2Space G]
    {P : (I → N) → Prop} {s : I → N} (hs : P s)
    (step : ∀ z, P z → ∀ i x, P (update z i x))
    {f g : (I → N) → G} (hf : Continuous f) (hg : Continuous g)
    (he : ∀ z, P z → f z = g z) : f = g := by
  funext z
  let t : Finset I → I → N := fun u i ↦ if i ∈ u then z i else s i
  have hp (u : Finset I) : P (t u) := by
    induction u using Finset.induction_on with
    | empty => simpa only [Finset.notMem_empty, ↓reduceIte, t] using hs
    | insert i u _ ih =>
      have hu : t (insert i u) = update (t u) i (z i) := by
        funext j
        by_cases hji : j = i
        · simp only [hji, Finset.mem_insert, true_or, ↓reduceIte, update_self, t]
        · simp only [Finset.mem_insert, hji, false_or, ne_eq, not_false_eq_true, update_of_ne, t]
      rw [hu]
      exact step _ ih _ _
  have ht : Tendsto t atTop (𝓝 z) := by
    apply tendsto_pi_nhds.mpr
    intro i
    apply EventuallyEq.tendsto
    filter_upwards [eventually_ge_atTop ({i} : Finset I)] with u hu
    exact ite_eq_left (Finset.singleton_subset_iff.mp hu)
  exact tendsto_nhds_unique_of_eventuallyEq (hf.continuousAt.tendsto.comp ht)
    (hg.continuousAt.tendsto.comp ht) (Eventually.of_forall (fun u ↦ he _ (hp u)))

theorem Strong.powers [T2Space G] (h : Strong ε) {f : (I → ε.ker) → G} (hf : Continuous f) :
    (∃ a, ∀ z, f z = a) ∨ (∃ (i : I) (a : G), ∀ z, f z = a * (z i).val) := by
  classical
  by_cases hex : ∃ (s : I → ε.ker) (i : I) (a : G),
      ∀ x : ε.ker, f (update s i x) = a * x.val
  · obtain ⟨s, i, a, hs⟩ := hex
    let P := fun z ↦ ∀ x : ε.ker, f (update z i x) = a * x.val
    have step (z : I → ε.ker) (hz : P z) (j : I) (y : ε.ker) : P (update z j y) := by
      intro x
      let F := fun (u v : ε.ker) ↦ f (update (update z j v) i u)
      have h₁ (v : ε.ker) : Continuous fun u ↦ F u v :=
        hf.comp (continuous_const.update i continuous_id)
      have h₂ (u : ε.ker) : Continuous (F u) :=
        hf.comp (((continuous_const (y := z)).update j continuous_id).update i continuous_const)
      exact h.rows h₁ h₂ (s := z j) (A := a)
        (fun u ↦ by simpa only [F, update_eq_self] using hz u) y x
    have hc : Continuous fun z : I → ε.ker ↦ a * (z i).val :=
      (h.left a).comp (continuous_subtypeVal.comp (continuous_apply i))
    have he := eq_of_updates (P := P) (s := s) hs step hf hc (fun z hz ↦ by
      simpa only [update_eq_self] using hz (z i))
    exact Or.inr ⟨i, a, congrFun he⟩
  have hconst (z : I → ε.ker) (i : I) (x : ε.ker) : f (update z i x) = f z := by
    obtain ⟨a, ha | ha⟩ := h.rigid (fun u ↦ f (update z i u))
      (hf.comp (continuous_const.update i continuous_id))
    · exact (ha x).trans (by simpa only [update_eq_self] using (ha (z i)).symm)
    · exact (hex ⟨z, i, a, ha⟩).elim
  have he := eq_of_updates (P := fun z ↦ f z = f 1) (s := 1) rfl
    (fun z hz i x ↦ (hconst z i x).trans hz) hf (continuous_const (y := f 1)) (fun _ hz ↦ hz)
  exact Or.inl ⟨f 1, congrFun he⟩

end Updates

end TopologyByExample.OpenProblems.Solutions.TbeOp2656

end
end _Consolidated_020

-- Source: TbeOp2656/Patterns.lean
section _Consolidated_021

/-!
# Encoding a well-order in the labels of a subgroup

The labels on a tuple are pairs indexed by weakly increasing pairs of vertices.
The label at an edge lists the values of a single vertex labelling at its two endpoints.
The dense kernel product forces the components of a pointed homeomorphism to be
projections. The labels force these projections to preserve the well-order.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Cardinal Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2656

open RecentProgress3Part1

variable {G : Type} [Group G] (ε : G →* Label × Label)

/-- A coordinate carries the two endpoint labels of an ordered pair. -/
abbrev Edge (J : Type) [LinearOrder J] := {p : J × J // p.1 ≤ p.2}

variable {J : Type} [LinearOrder J]

/-- A diagonal edge. -/
def loop (j : J) : Edge J := ⟨(j, j), le_rfl⟩

theorem loop_injective : Function.Injective (loop : J → Edge J) :=
  fun _ _ he ↦ congrArg (fun e : Edge J ↦ e.val.1) he

/-- The subgroup of tuples labelled consistently on all edges. -/
def pattern (J : Type) [LinearOrder J] : Subgroup (Edge J → G) where
  carrier := {x | ∃ s : J → Label, ∀ i : Edge J, ε (x i) = (s i.val.1, s i.val.2)}
  one_mem' := ⟨fun _ ↦ 1, fun _ ↦ map_one ε⟩
  mul_mem' := by
    rintro x y ⟨s, hs⟩ ⟨t, ht⟩
    refine ⟨s * t, fun i ↦ ?_⟩
    rw [Pi.mul_apply, map_mul, hs, ht]
    rfl
  inv_mem' := by
    rintro x ⟨s, hs⟩
    refine ⟨s⁻¹, fun i ↦ ?_⟩
    rw [Pi.inv_apply, map_inv, hs]
    rfl

variable {ε}

/-- The full kernel product lies inside the subgroup. -/
def includeKernel (x : Edge J → ε.ker) : pattern ε J :=
  ⟨fun i ↦ (x i).val, fun _ ↦ 1, fun i ↦ (x i).property⟩

/-- A vertex label read from a diagonal edge. -/
def tag (x : pattern ε J) (j : J) : Label := (ε (x.val (loop j))).1

theorem label_edge (x : pattern ε J) (i : Edge J) :
    ε (x.val i) = (tag x i.val.1, tag x i.val.2) := by
  obtain ⟨s, hs⟩ := x.property
  simp only [hs, tag, loop]

variable [TopologicalSpace G]

theorem Strong.tag_onto (h : Strong ε) (s : J → Label) : ∃ x : pattern ε J, tag x = s := by
  choose f hf using h.onto
  let x : pattern ε J := ⟨fun i ↦ f (s i.val.1, s i.val.2), s, fun _ ↦ hf _⟩
  exact ⟨x, by funext j; simp only [tag, loop, hf, x]⟩

theorem Strong.tag_separates (h : Strong ε) {i j : J}
    (he : ∀ x : pattern ε J, tag x i = tag x j) : i = j := by
  by_contra hne
  obtain ⟨a, b, hab⟩ := exists_pair_ne Label
  obtain ⟨x, hx⟩ := h.tag_onto (fun k ↦ if k = i then a else b)
  exact hab (by simpa only [hx, ↓reduceIte, Ne.symm hne] using he x)

theorem Strong.dense_includeKernel (h : Strong ε) :
    DenseRange (includeKernel (J := J) (ε := ε)) := by
  have hd : DenseRange (Subtype.val : ε.ker → G) := by
    change Dense (range _)
    rw [Subtype.range_val]
    exact h.dense
  have hp : DenseRange (Pi.map (fun _ : Edge J ↦ (Subtype.val : ε.ker → G))) :=
    DenseRange.piMap (fun _ ↦ hd)
  apply IsEmbedding.subtypeVal.toIsInducing.dense_iff.mpr
  intro x
  rw [← range_comp]
  exact hp x.val

theorem continuous_includeKernel :
    Continuous (includeKernel (J := J) (ε := ε)) :=
  (continuous_pi fun i ↦ continuous_subtypeVal.comp (continuous_apply i)).subtype_mk _

theorem Strong.pattern_left (h : Strong ε) : IsLeftTopologicalGroup (pattern ε J) := by
  intro a
  exact (continuous_pi fun i ↦
    (h.left (a.val i)).comp ((continuous_apply i).comp continuous_subtypeVal)).subtype_mk _

theorem Strong.component [T2Space G] (h : Strong ε) (f : pattern ε J ≃ₜ pattern ε J)
    (hf : f 1 = 1) (i : Edge J) :
    ∃ j : Edge J, ∀ x, (f x).val i = x.val j := by
  let g := fun x : pattern ε J ↦ (f x).val i
  have hg : Continuous g :=
    (continuous_apply i).comp (continuous_subtypeVal.comp f.continuous)
  rcases h.powers (hg.comp continuous_includeKernel) with ⟨a, ha⟩ | ⟨j, a, ha⟩
  · have he : g = fun _ ↦ a :=
      h.dense_includeKernel.equalizer hg continuous_const (funext ha)
    have ha' : a = 1 := by simpa [g, hf] using (congrFun he 1).symm
    obtain ⟨b, hb⟩ := h.ne_one
    obtain ⟨x, hx⟩ := f.surjective (includeKernel fun _ ↦ b)
    have he' := congrFun he x
    unfold g at he'
    rw [hx, ha'] at he'
    exact (hb (Subtype.ext he')).elim
  · have he : g = fun x ↦ a * x.val j :=
      h.dense_includeKernel.equalizer hg
        ((h.left a).comp ((continuous_apply j).comp continuous_subtypeVal)) (funext ha)
    have ha' : a = 1 := by simpa [g, hf] using (congrFun he 1).symm
    exact ⟨j, fun x ↦ (congrFun he x).trans (by rw [ha', one_mul])⟩

theorem Strong.vertex_map [T2Space G] (h : Strong ε) (f : pattern ε J ≃ₜ pattern ε J)
    (hf : f 1 = 1) :
    ∃ p : J → J, Monotone p ∧ (∀ x j, tag (f x) j = tag x (p j)) ∧
      ∀ i : Edge J, ∃ k : Edge J, k.val = (p i.val.1, p i.val.2) ∧
        ∀ x, (f x).val i = x.val k := by
  choose σ hσ using h.component f hf
  let p := fun j ↦ (σ (loop j)).val.1
  have ht (x : pattern ε J) (j : J) : tag (f x) j = tag x (p j) := by
    rw [tag, hσ, label_edge]
  have he (i : Edge J) : (σ i).val = (p i.val.1, p i.val.2) := by
    have hh (x : pattern ε J) :
        (tag x (σ i).val.1, tag x (σ i).val.2) =
        (tag x (p i.val.1), tag x (p i.val.2)) := by
      rw [← label_edge, ← hσ, label_edge, ht, ht]
    exact Prod.ext (h.tag_separates fun x ↦ (Prod.mk.inj (hh x)).1)
      (h.tag_separates fun x ↦ (Prod.mk.inj (hh x)).2)
  refine ⟨p, ?_, ht, fun i ↦ ⟨σ i, he i, hσ i⟩⟩
  intro i j hij
  let k : Edge J := ⟨(i, j), hij⟩
  have hk := (σ k).property
  change (σ k).val.1 ≤ (σ k).val.2 at hk
  rw [he] at hk
  exact hk

theorem Strong.pattern_unique [T2Space G] [WellFoundedLT J] (h : Strong ε) :
    IsUniquelyHomogeneous (pattern ε J) := by
  apply unique_of_left h.pattern_left
  intro f hf x
  obtain ⟨p, hp, ht, he⟩ := h.vertex_map f hf
  obtain ⟨q, hq, hs, -⟩ := h.vertex_map f.symm (f.symm_apply_eq.mpr hf.symm)
  have hqp : Function.LeftInverse q p := fun i ↦
    h.tag_separates fun y ↦ by rw [← hs, ← ht, f.apply_symm_apply]
  have hpq : Function.LeftInverse p q := fun i ↦
    h.tag_separates fun y ↦ by rw [← ht, ← hs, f.symm_apply_apply]
  have hpid (j : J) : p j = j := by
    have h₁ : p j ≤ q (p j) := (hq.strictMono_of_injective hpq.injective).le_apply
    exact le_antisymm (h₁.trans_eq (hqp j)) (hp.strictMono_of_injective hqp.injective).le_apply
  apply Subtype.ext
  funext i
  obtain ⟨k, hk, hfk⟩ := he i
  rw [hpid, hpid] at hk
  exact (hfk x).trans (congrArg x.val (Subtype.ext hk))

theorem Strong.pattern_weight [T2Space G] (h : Strong ε) :
    #J ≤ topWeight (pattern ε J) := by
  classical
  unfold topWeight
  refine le_csInf ?_ ?_
  · exact ⟨_, _, TopologicalSpace.isTopologicalBasis_opens, rfl⟩
  rintro _ ⟨B, hb, rfl⟩
  obtain ⟨a, ha⟩ := h.ne_one
  let d : J → pattern ε J := fun j ↦ includeKernel (Function.update 1 (loop j) a)
  let U := fun j : J ↦ {x : pattern ε J | x.val (loop j) ≠ 1}
  have ho (j : J) : IsOpen (U j) :=
    isOpen_ne.preimage ((continuous_apply (loop j)).comp continuous_subtypeVal)
  have hm (j : J) : d j ∈ U j := by
    change (Function.update (1 : Edge J → ε.ker) (loop j) a (loop j)).val ≠ 1
    rw [Function.update_self]
    exact fun he ↦ ha (Subtype.ext he)
  choose V hV hd hu using fun j ↦ hb.exists_subset_of_mem_open (hm j) (ho j)
  apply mk_le_of_injective (f := fun j ↦ (⟨V j, hV j⟩ : B))
  intro i j he
  have hmem : d i ∈ U j := hu j ((show V i = V j from congrArg Subtype.val he) ▸ hd i)
  by_contra hne
  apply hmem
  change (Function.update (1 : Edge J → ε.ker) (loop i) a (loop j)).val = 1
  rw [Function.update_of_ne (fun he ↦ hne (loop_injective he.symm))]
  rfl

/-- Problem 17.13(a) of Arhangel'skii and van Mill, TBE-OP-3806. -/
theorem largeWeight : UniquelyHomogeneousSpacesArbitrarilyLargeWeight := by
  obtain ⟨G, _, _, ε, hT, h⟩ := exists_strong
  intro κ
  refine ⟨pattern ε κ.ord.ToType, inferInstance, inferInstance, h.pattern_unique, ?_⟩
  exact (mk_ord_toType κ).symm.le.trans h.pattern_weight

end TopologyByExample.OpenProblems.Solutions.TbeOp2656

end
end _Consolidated_021

-- Source: TbeOp3453.lean
section _Consolidated_022

/-!
# TBE-OP-3453: a non-`G_δ` subset of the Cantor cube with countable dense homogeneous power

Hrušák and Zamora Avilés asked whether there is a subset `X` of the Cantor cube `2^ℕ` which is not
Polish (equivalently, not a `G_δ`) but whose countable power `X^ℕ` is countable dense homogeneous.
A. Medini, *Countable dense homogeneity in powers of zero-dimensional definable spaces*, Canad.
Math. Bull. 58 (2015), 334–349, Theorem 8.4 (p. 345), gives a ZFC answer: the complement of a
`λ′`-set of size `ω₁` which is h-homogeneously embedded in `2^ℕ`.

We prove `proved` along the lines of Medini's argument, with these changes.

* The `λ′`-set is the uncountable tail-saturated `λ′`-set of `TbeOp0149.exists_good_set` (built
  from a Hausdorff gap); tail saturation plays the role of Medini's Proposition 8.3, since
  replacing a prefix maps the set onto its trace on a cylinder.
* We work directly in `ℕ → ℕ → Bool` instead of transporting `(2^ℕ)^ℕ` to `2^ℕ`; the
  h-homogeneous embedding of `X^ℕ` is given by the moves of `TbeOp3453.Basic` (prefix
  replacements in finitely many rows), and countable control of `X^ℕ` is checked row by row
  (Medini's Propositions 8.1 and 8.2 for this case).
* In place of Knaster–Reichbach covers and systems (Medini's Lemma 5.1, Theorem 6.1 and
  Corollary 6.2) the homeomorphism of his Theorem 7.3 is obtained as the coordinatewise limit of
  a sequence of homeomorphisms (`TbeOp3453.Fusion`, `TbeOp3453.Core`): closed sets of the control
  family are frozen after refitting the current homeomorphism off the frozen set into one that is
  locally a move (`TbeOp3453.Refit`), and points are matched by flipping finitely many entries.
* That `X` is not a `G_δ` is shown with the Baire category theorem on a perfect compact subset of
  the complement, rather than by quoting that an uncountable Borel set contains a Cantor set.

The arXiv version of the paper (Sections 2 and 5–8) was read.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3453

open TopologyByExample.OpenProblems TbeOp0149

/-- In ZFC there is a non-`G_δ` subset of the Cantor cube whose countable power is countable
dense homogeneous: the complement of an uncountable tail-saturated `λ′`-set. -/
theorem proved : RecentProgress3Part1.ZfcNonGDeltaCantorSubsetCountablePowerCdh := by
  obtain ⟨Y, hs, hY, hL, hc⟩ := exists_good_set
  exact ⟨Yᶜ, not_isGδ_compl hL hc, cdh_power hs hY hL⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp3453

end
end _Consolidated_022

-- Source: TbeOp2656/CrossRatio.lean
section _Consolidated_023

/-!
# Recovering a coordinate map from three evaluations

A fractional linear transformation preserves the cross-ratio identity in cleared
form, even when the variable point is one of the three reference points. Solving for
its image uses a denominator which cannot vanish. This provides joint continuity
of a fourth evaluation, also when inputs and outputs are interchanged.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Cardinal Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2656

/-- The cross-ratio equation with denominators cleared. -/
def Balanced (a b c x A B C y : ℂ) : Prop :=
  (x - a) * (b - c) * (B - A) * (y - C) = (x - c) * (b - a) * (B - C) * (y - A)

/-- A triple of pairwise distinct values. -/
def Triple (a b c : ℂ) : Prop := a ≠ b ∧ a ≠ c ∧ b ≠ c

variable {a b c x A B C y : ℂ}

theorem Balanced.symm (h : Balanced a b c x A B C y) : Balanced A B C y a b c x := by
  unfold Balanced at *
  linear_combination -h

theorem frac_sub {g : Motion} {i : Bool} (hx : den g i x ≠ 0) (ha : den g i a ≠ 0) :
    frac g i x - frac g i a =
    (((g.1 i).val 0 0 * (g.1 i).val 1 1 - (g.1 i).val 0 1 * (g.1 i).val 1 0) *
      (x - a)) / (den g i x * den g i a) := by
  unfold frac
  field_simp
  unfold num den
  ring

theorem balanced_frac {g : Motion} {i : Bool} (ha : den g i a ≠ 0) (hb : den g i b ≠ 0)
    (hc : den g i c ≠ 0) (hx : den g i x ≠ 0) :
    Balanced a b c x (frac g i a) (frac g i b) (frac g i c) (frac g i x) := by
  rw [Balanced, frac_sub hb ha, frac_sub hx hc, frac_sub hb hc, frac_sub hx ha]
  field_simp

theorem Balanced.den_ne (h : Balanced a b c x A B C y) (ht : Triple a b c)
    (ht' : Triple A B C) :
    (x - a) * (b - c) * (B - A) - (x - c) * (b - a) * (B - C) ≠ 0 := by
  intro hz
  have he := sub_eq_zero.mp hz
  unfold Balanced at h
  rw [← he] at h
  have h₀ : (x - a) * (b - c) * (B - A) = 0 := by
    by_contra hne
    exact ht'.2.1 (sub_right_inj.mp (mul_left_cancel₀ hne h)).symm
  have h₁ := he.symm.trans h₀
  have hxa : x = a := sub_eq_zero.mp (of_not_not (fun hne ↦
    mul_ne_zero (mul_ne_zero hne (sub_ne_zero.mpr ht.2.2)) (sub_ne_zero.mpr ht'.1.symm) h₀))
  have hxc : x = c := sub_eq_zero.mp (of_not_not (fun hne ↦
    mul_ne_zero (mul_ne_zero hne (sub_ne_zero.mpr ht.1.symm)) (sub_ne_zero.mpr ht'.2.2) h₁))
  exact ht.2.1 (hxa.symm.trans hxc)

theorem Balanced.recover (h : Balanced a b c x A B C y) (ht : Triple a b c)
    (ht' : Triple A B C) :
    y = ((x - a) * (b - c) * (B - A) * C - (x - c) * (b - a) * (B - C) * A) /
      ((x - a) * (b - c) * (B - A) - (x - c) * (b - a) * (B - C)) := by
  apply (eq_div_iff (h.den_ne ht ht')).mpr
  unfold Balanced at h
  linear_combination h

theorem continuous_fourth {Z : Type} [TopologicalSpace Z]
    {a b c x A B C y : Z → ℂ} (ha : Continuous a) (hb : Continuous b)
    (hc : Continuous c) (hx : Continuous x) (hA : Continuous A) (hB : Continuous B)
    (hC : Continuous C) (ht : ∀ z, Triple (a z) (b z) (c z))
    (ht' : ∀ z, Triple (A z) (B z) (C z))
    (h : ∀ z, Balanced (a z) (b z) (c z) (x z) (A z) (B z) (C z) (y z)) :
    Continuous y := by
  let u := (x - a) * (b - c) * (B - A)
  let v := (x - c) * (b - a) * (B - C)
  have hu : Continuous u := ((hx.sub ha).mul (hb.sub hc)).mul (hB.sub hA)
  have hv : Continuous v := ((hx.sub hc).mul (hb.sub ha)).mul (hB.sub hC)
  have he : y = (u * C - v * A) / (u - v) :=
    funext fun z ↦ (h z).recover (ht z) (ht' z)
  rw [he]
  exact ((hu.mul hC).sub (hv.mul hA)).div (hu.sub hv) fun z ↦ (h z).den_ne (ht z) (ht' z)

end TopologyByExample.OpenProblems.Solutions.TbeOp2656

end
end _Consolidated_023

-- Source: TbeOp2656/Separable.lean
section _Consolidated_024

/-!
# Separable powers indexed by at most continuum many coordinates

In the Hewitt–Marczewski–Pondiczery argument, distinct binary codes distinguish
all coordinates. On a finite family of coordinates finitely many bits suffice, so
the countably many tuples obtained from finite sets of bits are dense.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Cardinal Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2656

open TopologicalSpace

/-- A function of finitely many bits with values in the natural numbers. -/
abbrev Simple := Σ s : Finset ℕ, (s → Bool) → ℕ

variable {I N : Type}

/-- Apply a function of finitely many bits to the binary code of an index. -/
def sample (e : I ↪ (ℕ → Bool)) (q : Simple) (i : I) : ℕ :=
  q.2 fun n ↦ e i n.val

theorem sample_finite (e : I ↪ (ℕ → Bool)) (z : I → ℕ) (u : Finset I) :
    ∃ q, ∀ i ∈ u, sample e q i = z i := by
  classical
  have hd (i j : I) : ∃ n, e i n = e j n → i = j := by
    by_cases h : i = j
    · exact ⟨0, fun _ ↦ h⟩
    obtain ⟨n, hn⟩ := Function.ne_iff.mp (e.injective.ne h)
    exact ⟨n, fun he ↦ (hn he).elim⟩
  choose d hd using hd
  let s := u.biUnion fun i ↦ u.image (d i)
  let k : u → s → Bool := fun i n ↦ e i.val n.val
  have hk : Function.Injective k := by
    intro i j he
    have hm : d i j ∈ s := Finset.mem_biUnion.mpr
      ⟨i, i.property, Finset.mem_image.mpr ⟨j, j.property, rfl⟩⟩
    exact Subtype.ext (hd i j (congrFun he ⟨d i j, hm⟩))
  refine ⟨⟨s, Function.extend k (fun i ↦ z i.val) (fun _ ↦ 0)⟩, ?_⟩
  exact fun i hi ↦ hk.extend_apply (fun i ↦ z i.val) (fun _ ↦ 0) ⟨i, hi⟩

theorem separable_power [TopologicalSpace N] [SeparableSpace N] [Nonempty N]
    (hI : #I ≤ 𝔠) : SeparableSpace (I → N) := by
  classical
  have hcard : #I ≤ #(ℕ → Bool) := by
    simpa only [mk_arrow, lift_id, mk_bool, mk_nat, two_power_aleph0] using hI
  obtain ⟨e⟩ := (le_def _ _).mp hcard
  let d := Pi.map fun _ : I ↦ denseSeq N
  let D := range (d ∘ sample e)
  have hd : DenseRange d := DenseRange.piMap fun _ ↦ denseRange_denseSeq N
  refine ⟨D, countable_range _, ?_⟩
  have hs : range d ⊆ closure D := by
    rintro _ ⟨z, rfl⟩
    choose q hq using sample_finite e z
    let t : Finset I → I → N := fun u ↦ d (sample e (q u))
    have ht : Tendsto t atTop (𝓝 (d z)) := by
      apply tendsto_pi_nhds.mpr
      intro i
      apply EventuallyEq.tendsto
      filter_upwards [eventually_ge_atTop ({i} : Finset I)] with u hu
      exact congrArg (denseSeq N) (hq u i (Finset.singleton_subset_iff.mp hu))
    exact mem_closure_of_tendsto ht (Eventually.of_forall fun u ↦ ⟨q u, rfl⟩)
  exact fun x ↦ closure_minimal hs isClosed_closure (hd x)

end TopologyByExample.OpenProblems.Solutions.TbeOp2656

end
end _Consolidated_024
