/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.HomeomorphismObstructions
public import TopologyByExample.OpenProblems.Resolved.OnePointHomeomorphisms
public import TopologyByExample.OpenProblems.Resolved.ZeroModels
public import TopologyByExample.OpenProblems.Resolved.RowCompactOpen
public import TopologyByExample.OpenProblems.Resolved.TrivialField
public import TopologyByExample.OpenProblems.Resolved.SharpConnected
public import TopologyByExample.OpenProblems.Resolved.SharpCompactOpen
import all TopologyByExample.OpenProblems.Resolved.SharpCompactOpen

/-!
# One-point compactifications of uniquely homogeneous graphs

There is a connected separable metrizable uniquely homogeneous space `X` whose homeomorphism group
is Boolean and not a topological group in the compact-open topology. More precisely, there are
homeomorphisms `s i` and `t i` of order two that converge to the identity, while `s i (t i o)` does
not converge to `o` for some point `o`. So the results on one-point compactifications apply. The
one-point compactification of `X` is a compact connected T₁ space, the homeomorphisms of `X` extend
uniquely to it, and they fix the point at infinity.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology TopologicalSpace OnePoint

namespace TopologyByExample.OpenProblems.Resolved.OnePointGraphs

open SharpGraphs FrontierMined OnePointHomeomorphisms

/-! ### The uniquely homogeneous space -/

private theorem F₂.add_self {V : Type} [AddCommGroup V] [Module F₂ V] (v : V) : v + v = 0 := by
  rw [← two_smul F₂ v, F₂.two_eq_zero, zero_smul]

section

private theorem hc : Compatible (rowQuadratic F₂ Unit ℕ) (fun _ ↦ False) () :=
  compatible_row not_false

private abbrev Y (S : RowSkeleton F₂ Unit ℕ Unit ()) : Type := Sharp S fun _ ↦ False

variable (S : RowSkeleton F₂ Unit ℕ Unit ())

private noncomputable def s₀ (p : ℕ × ℕ) : Y S := seedPoint S _ ⟨p, 0⟩

private noncomputable def s₁ (p : ℕ × ℕ) : Y S := seedPoint S _ ⟨p, 1⟩

variable {S}

private theorem symm_move (x : Y S) : (move hc x).symm = move hc x := by
  have h : inv x = x := sharp_ext fun k ↦ by
    change -(sign x k • vis k x.val) = vis k x.val
    rw [sign_of_not_refl not_false, one_smul]
    exact neg_eq_of_add_eq_zero_left (F₂.add_self _)
  refine Homeomorph.ext fun y ↦ ?_
  change act (inv x) y = act x y
  rw [h]

private theorem not_tendsto {l : Filter (ℕ × ℕ)} [l.NeBot] (hs : Tendsto (s₀ S) l (𝓝 origin))
    (ht : Tendsto (s₁ S) l (𝓝 origin)) :
    ¬Tendsto (fun p ↦ move hc (s₀ S p) (move hc (s₁ S p) origin)) l (𝓝 origin) := by
  intro h2
  let s := s₀ S
  let t := s₁ S
  let q := rowQuadratic F₂ Unit ℕ
  have z {r : ℕ × ℕ → Y S} (hr : Tendsto r l (𝓝 origin)) :
      Tendsto (fun i ↦ (r i).val.2) l (𝓝 0) := by
    have := ((continuous_snd.comp continuous_subtypeVal).tendsto _).comp hr
    rw [show (Prod.snd ∘ Subtype.val) (origin : Y S) = 0 by
      rw [Function.comp_apply, origin_val]; rfl] at this
    exact this
  have h4 : Tendsto (fun i ↦ (t i).val.2 + q.polar ((s i).val.1 ()).2 ((t i).val.1 ()).2 +
      (s i).val.2) l (𝓝 0) := by
    refine (z h2).congr fun i ↦ ?_
    change (act (s i) (act (t i) origin)).val.2 = _
    rw [act_origin, act_snd hc, sign_of_not_refl not_false, one_smul]
  have h5 := (h4.sub (z ht)).sub (z hs)
  rw [sub_zero, sub_zero] at h5
  have h6 : Tendsto (fun i ↦ q.polar ((s i).val.1 ()).2 ((t i).val.1 ()).2) l (𝓝 0) :=
    h5.congr fun i ↦ by abel
  have h7 := h6.norm
  rw [norm_zero] at h7
  have hst (p : ℕ × ℕ) : 1 ≤ ‖q.polar ((s p).val.1 ()).2 ((t p).val.1 ()).2‖ := by
    simp only [s, t, s₀, s₁]
    rw [seedPoint_snd_fst, seedPoint_snd_fst, norm_polar_seed_zero]
    change 1 ≤ ‖Rows.unit p (Base.upTo 1) p.1 p.2‖
    rw [Rows.unit_self, norm_unit_one]
  exact absurd (ge_of_tendsto h7 (Eventually.of_forall hst)) (by norm_num)

private theorem discontinuous (S : RowSkeleton F₂ Unit ℕ Unit ()) :
    Discontinuous (Y S) := by
  have hl : Tendsto (fun p : ℕ × ℕ ↦ p.1) ((atTop : Filter ℕ).curry atTop) atTop :=
    tendsto_fst.mono_left curry_le_prod
  have hsnd : Continuous fun a : finPairs F₂ Unit ℕ ↦ a.val.2 :=
    continuous_snd.comp continuous_subtypeVal
  have hne : ((atTop : Filter ℕ).curry (atTop : Filter ℕ)).NeBot := ⟨fun h ↦ by
    have h1 : ∀ᶠ _ in (atTop : Filter ℕ).curry (atTop : Filter ℕ), False := by
      rw [h]
      exact eventually_bot
    rw [eventually_curry_iff] at h1
    exact h1.exists.elim fun _ h2 ↦ h2.exists.elim fun _ h3 ↦ h3⟩
  let : TopologicalSpace (Y S ≃ₜ Y S) :=
    compactOpenHomeoTopology _
  have hs : Tendsto (fun p ↦ move hc (s₀ S p))
      ((atTop : Filter ℕ).curry atTop) (𝓝 (Homeomorph.refl (Y S))) := by
    refine tendsto_move hc (fun _ ↦ seedPoint_mem _) (tendsto_seedPoint_row S hl 0)
      fun C hC ε hε ↦ ?_
    rw [eventually_curry_iff]
    refine .of_forall fun n ↦ ?_
    simp only [s₀]
    filter_upwards [row_small (continuous_snd.comp hsnd)
      (fun a ↦ (mem_finPairs.mp a.property).2) hC hε n] with m hm c hcC
    rw [seedPoint_snd_fst, norm_polar_seed_zero]
    exact hm c hcC
  have ht : Tendsto (fun p ↦ move hc (s₁ S p))
      ((atTop : Filter ℕ).curry atTop) (𝓝 (Homeomorph.refl (Y S))) := by
    refine tendsto_move hc (fun _ ↦ seedPoint_mem _) (tendsto_seedPoint_row S hl 1)
      fun C hC ε hε ↦ ?_
    rw [eventually_curry_iff]
    refine .of_forall fun n ↦ ?_
    simp only [s₁]
    filter_upwards [row_small (continuous_fst.comp hsnd)
      (fun a ↦ (mem_finPairs.mp a.property).1) hC hε n] with m hm c hcC
    rw [seedPoint_snd_fst, norm_polar_seed_one]
    exact hm c hcC
  have hs' := (continuous_induced_dom.tendsto (Homeomorph.refl (Y S))).comp hs
  have ht' := (continuous_induced_dom.tendsto (Homeomorph.refl (Y S))).comp ht
  refine ⟨ℕ × ℕ, (atTop : Filter ℕ).curry atTop, fun p ↦ move hc (s₀ S p),
    fun p ↦ move hc (s₁ S p), origin, hs', ?_, ht', ?_,
    not_tendsto (tendsto_seedPoint_row S hl 0) (tendsto_seedPoint_row S hl 1)⟩
  · simp only [symm_move]
    exact hs'
  · simp only [symm_move]
    exact ht'

end

/-- There is a connected separable metrizable uniquely homogeneous space with an abelian torsion
homeomorphism group in which composition is discontinuous. -/
theorem exists_space : ∃ (X : Type) (_ : TopologicalSpace X), UniquelyHomogeneousSpace X ∧
    MetrizableSpace X ∧ SeparableSpace X ∧ PreconnectedSpace X ∧ Uncountable X ∧
    NoncompactSpace X ∧ AbelianHomeomorphismGroup X ∧ TorsionHomeomorphismGroup X ∧
    ¬CountableHomeomorphismGroup X ∧ Discontinuous X := by
  obtain ⟨S⟩ := nonempty_rowSkeleton F₂ Unit ℕ Unit ()
  have := separableSpace_finPairs (F := F₂) (D := Unit) (L := ℕ)
  have ha : Anchored S fun _ ↦ False := anchored_row S fun _ h ↦ (h rfl).elim
  exact ⟨Sharp S fun _ ↦ False, inferInstance, uniquelyHomogeneous hc ha, inferInstance,
    separable_graph _, preconnectedSpace_sharp S _, uncountable_sharp S _,
    not_compactSpace_iff.1 (not_compactSpace S _), abelian hc ha fun _ ↦ not_false,
    torsion hc ha two_pos F₂.two_eq_zero, not_countableHomeo hc, discontinuous S⟩

/-! ### The one-point compactification -/

private theorem extension : ∃ (X : Type) (_ : TopologicalSpace X), T1Space X ∧ CompactSpace X ∧
    PreconnectedSpace X ∧ AbelianHomeomorphismGroup X ∧ TorsionHomeomorphismGroup X ∧
    HomeomorphismFixedPointProperty X ∧ FinitelyManyOrbitsSpace X ∧ ¬HomogeneousSpace X ∧
    ¬OpenOrbitsSpace X ∧ ¬CountableDenseHomogeneousSpace X ∧ ¬CompactOpenHomeoGroup X := by
  obtain ⟨X, _, hu, _, _, _, hun, _, ha, ht, -, hd⟩ := exists_space
  have : HomogeneousSpace X := ⟨fun x y ↦ (hu.out x y).exists⟩
  have : Nontrivial X := inferInstance
  have hfix := fixes_infty hd
  choose r hr using exists_eq_congr hd
  have hinj {f g : OnePoint X ≃ₜ OnePoint X} (h : ∀ x : X, f x = g x) : f = g := by
    ext x
    induction x using OnePoint.rec with
    | infty => rw [hfix, hfix]
    | coe x => exact h x
  have horb : {y : OnePoint X | ∃ h : OnePoint X ≃ₜ OnePoint X, h ∞ = y} = {∞} := by
    ext y
    exact ⟨fun ⟨h, hh⟩ ↦ hh.symm.trans (hfix h), fun h ↦ ⟨Homeomorph.refl _, h.symm⟩⟩
  have hno : ¬IsOpen ({∞} : Set (OnePoint X)) := fun h ↦ by
    obtain ⟨x, hx⟩ := denseRange_coe.exists_mem_open h ⟨∞, rfl⟩
    exact coe_ne_infty x hx
  have hiter (f : OnePoint X ≃ₜ OnePoint X) (n : ℕ) (x : X) :
      (f : OnePoint X → OnePoint X)^[n] x = ((r f : X → X)^[n] x : X) := by
    induction n with
    | zero => rfl
    | succ n ih => rw [Function.iterate_succ_apply', Function.iterate_succ_apply', ih, hr]
  refine ⟨OnePoint X, inferInstance, inferInstance, inferInstance, inferInstance, ⟨fun f g ↦ ?_⟩,
    ⟨fun f ↦ ?_⟩, ⟨fun f ↦ ⟨∞, hfix f⟩⟩, ⟨?_⟩, fun h ↦ ?_, fun h ↦ hno (horb ▸ h.out ∞),
    fun h ↦ ?_, not_compactOpen hd⟩
  · refine hinj fun x ↦ ?_
    change g (f x) = f (g x)
    rw [hr, hr, hr, hr]
    exact congrArg OnePoint.some (DFunLike.congr_fun (ha.out (r f) (r g)) x)
  · obtain ⟨n, hn, h⟩ := ht.out (r f)
    refine ⟨n, hn, funext fun x ↦ ?_⟩
    induction x using OnePoint.rec with
    | infty => exact Function.iterate_fixed (hfix f) n
    | coe x => rw [hiter, h]; rfl
  · refine Finite.of_surjective (fun b : Bool ↦ (⟦if b then ∞ else
      ((Classical.arbitrary X : X) : OnePoint X)⟧ : Quotient (homeoOrbitSetoid (OnePoint X)))) ?_
    refine Quotient.ind fun x ↦ ?_
    induction x using OnePoint.rec with
    | infty => exact ⟨true, rfl⟩
    | coe x =>
      obtain ⟨h, hh⟩ := HomogeneousSpace.out (Classical.arbitrary X) x
      exact ⟨false, Quotient.sound ⟨h.onePointCongr, congrArg OnePoint.some hh⟩⟩
  · obtain ⟨f, hf⟩ := h.out ∞ ((Classical.arbitrary X : X) : OnePoint X)
    exact coe_ne_infty _ (hf.symm.trans (hfix f))
  · refine not_cdh_of_uniquelyHomogeneous hu hun ⟨fun D₁ D₂ h₁ h₁' h₂ h₂' ↦ ?_⟩
    obtain ⟨f, hf⟩ := h.out ((↑) '' D₁) ((↑) '' D₂) (h₁.image _)
      (denseRange_coe.dense_image continuous_coe h₁') (h₂.image _)
      (denseRange_coe.dense_image continuous_coe h₂')
    refine ⟨r f, coe_injective.image_injective ?_⟩
    rw [← hf, image_image, image_image]
    exact image_congr fun x _ ↦ (hr f x).symm

/-- **TBE-OP-11518**: some compact connected T₁ space with finitely many orbits is not uniquely
homogeneous, and its homeomorphism group is torsion but not topological. -/
theorem op11518 : HomeomorphismObstructionRowMUA11518 := by
  obtain ⟨X, _, _, _, _, ha, ht, hf, ho, hh, hoo, hd, hc⟩ := extension
  exact ⟨X, inferInstance, inferInstance, ht, hc, fun h ↦ hh ⟨fun x y ↦ (h.out x y).exists⟩, ho,
    inferInstance, inferInstance, inferInstance⟩

/-- **TBE-OP-11531**: some compact connected T₁ space has the fixed point property for
homeomorphisms, and its homeomorphism group is torsion but not topological. -/
theorem op11531 : HomeomorphismObstructionRowMUA11531 := by
  obtain ⟨X, _, _, _, _, ha, ht, hf, ho, hh, hoo, hd, hc⟩ := extension
  exact ⟨X, inferInstance, inferInstance, ht, hc, hf, inferInstance, inferInstance, inferInstance⟩

/-- **TBE-OP-11543**: some compact T₁ space has finitely many orbits, which are not all open, is
not countable dense homogeneous, and its homeomorphism group is abelian but not topological. -/
theorem op11543 : HomeomorphismObstructionRowMUA11543 := by
  obtain ⟨X, _, _, _, _, ha, ht, hf, ho, hh, hoo, hd, hc⟩ := extension
  exact ⟨X, inferInstance, inferInstance, ha, hc, ho, hoo, hd, inferInstance, inferInstance⟩

/-- **TBE-OP-11547**: some compact connected T₁ space has the fixed point property for
homeomorphisms, and its homeomorphism group is abelian but not topological. -/
theorem op11547 : HomeomorphismObstructionRowMUA11547 := by
  obtain ⟨X, _, _, _, _, ha, ht, hf, ho, hh, hoo, hd, hc⟩ := extension
  exact ⟨X, inferInstance, inferInstance, ha, hc, hf, inferInstance, inferInstance, inferInstance⟩

/-- **TBE-OP-11551**: some compact connected T₁ space with finitely many orbits is not
homogeneous, and its homeomorphism group is abelian but not topological. -/
theorem op11551 : HomeomorphismObstructionRowMUA11551 := by
  obtain ⟨X, _, _, _, _, ha, ht, hf, ho, hh, hoo, hd, hc⟩ := extension
  exact ⟨X, inferInstance, inferInstance, ha, hc, hh, ho, inferInstance, inferInstance,
    inferInstance⟩

end TopologyByExample.OpenProblems.Resolved.OnePointGraphs
