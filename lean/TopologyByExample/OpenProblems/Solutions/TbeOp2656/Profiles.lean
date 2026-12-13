/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp2656.Properties
public import TopologyByExample.OpenProblems.Solutions.TbeOp2656.Separable

/-!
# Three nonabelian uniquely homogeneous homeomorphism profiles

The orbit itself is metrizable. The subgroup indexed by a well-order of size continuum
is separable, while a longer well-order produces a nonseparable subgroup. Neither
subgroup is first countable. The same coordinate projection arguments establish
the other requirements.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Cardinal Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2656

open HomeomorphismProfiles TopologicalSpace

attribute [local instance] orbitTopology

local instance : MetrizableSpace orbitGroup := orbit_embedding.metrizableSpace

local instance : SecondCountableTopology orbitGroup := orbit_embedding.secondCountableTopology

local instance : SecondCountableTopology label.ker := IsEmbedding.subtypeVal.secondCountableTopology

theorem orbit_system : System (fun _ : Unit ↦ MonoidHom.id orbitGroup) := by
  refine ⟨orbit_strong.left, orbit_strong.unique, ?_, fun _ a ↦ ⟨a.val, rfl⟩⟩
  exact IsInducing.of_comp (continuous_pi fun _ ↦ continuous_id)
    (continuous_apply ()) IsInducing.id

/-- The metrizable homeomorphism profile TBE-OP-6178. -/
theorem metrizableProfile : HomeomorphismProfile00000110011100001101100 := by
  let d := (MonoidHom.fst Label Label).comp label
  obtain ⟨x, hx⟩ := label_onto (Multiplicative.ofAdd 1, 1)
  have hx' : d x = Multiplicative.ofAdd 1 := congrArg Prod.fst hx
  have hd : DenseRange (Subtype.val : label.ker → orbitGroup) := by
    change Dense (range _)
    rw [Subtype.range_val]
    exact orbit_strong.dense
  obtain ⟨D, hc, hD⟩ := exists_countable_dense label.ker
  have h := orbit_system
  refine ⟨orbitGroup, inferInstance, ⟨h.unique⟩, h.notCompact (), inferInstance, inferInstance,
    h.notCountable (), h.notAbelian (), h.notTorsion d hx', h.compactOpen, ?_⟩
  apply h.notCDH d hx' (hc.image Subtype.val) (hd.dense_image continuous_subtypeVal hD)
  rintro _ ⟨a, _, rfl⟩
  exact congrArg Prod.fst (MonoidHom.mem_ker.mp a.property)

variable {J : Type} [LinearOrder J]

/-- The projection to the orbit at one edge of the well-order. -/
def project (i : Edge J) : pattern label J →* orbitGroup :=
  (Pi.evalMonoidHom (fun _ ↦ orbitGroup) i).comp (pattern label J).subtype

theorem pattern_system [WellFoundedLT J] : System (project (J := J)) :=
  ⟨orbit_strong.pattern_left, orbit_strong.pattern_unique, IsInducing.subtypeVal,
    fun _ a ↦ ⟨includeKernel (fun _ ↦ a), rfl⟩⟩

theorem pattern_not_metric (hJ : ℵ₀ < #J) : ¬ MetrizableSpace (pattern label J) := by
  classical
  intro hm
  obtain ⟨a, ha⟩ := orbit_strong.ne_one
  let d : J → pattern label J := fun j ↦ includeKernel (Function.update 1 (loop j) a)
  have hn (j : J) : d j ≠ 1 := by
    intro he
    have he' : (Function.update (1 : Edge J → label.ker) (loop j) a (loop j)).val = 1 :=
      congrArg (fun x : pattern label J ↦ x.val (loop j)) he
    rw [Function.update_self] at he'
    exact ha (Subtype.ext he')
  have ht : Tendsto d cofinite (𝓝 1) := by
    apply tendsto_subtype_rng.mpr
    apply tendsto_pi_nhds.mpr
    intro i
    apply EventuallyEq.tendsto
    filter_upwards [eventually_cofinite_ne i.val.1] with j hj
    change (Function.update (1 : Edge J → label.ker) (loop j) a i).val = 1
    rw [Function.update_of_ne (fun he ↦ hj (congrArg (fun k : Edge J ↦ k.val.1) he.symm))]
    rfl
  obtain ⟨U, hU⟩ := (𝓝 (1 : pattern label J)).exists_antitone_basis
  have hc (n : ℕ) : (d ⁻¹' U n)ᶜ.Countable :=
    (mem_cofinite.mp (ht (hU.mem n))).countable
  have hu : (Set.univ : Set J).Countable := by
    apply (countable_iUnion hc).mono
    intro j _
    obtain ⟨n, hn'⟩ := hU.mem_iff.mp (compl_singleton_mem_nhds (hn j).symm)
    exact mem_iUnion.mpr ⟨n, fun h ↦ hn' h rfl⟩
  have := countable_univ_iff.mp hu
  exact hJ.not_ge mk_le_aleph0

theorem pattern_profile [WellFoundedLT J] (hJ : #J = 𝔠) :
    HomeomorphismProfile00000110011100001101000 := by
  have hI : #(Edge J) ≤ 𝔠 := by
    apply (mk_subtype_le _).trans
    rw [mk_prod, lift_id, hJ, mul_eq_self aleph0_lt_continuum.le]
  have hsep : SeparableSpace (Edge J → label.ker) := separable_power hI
  have hd := orbit_strong.dense_includeKernel (J := J)
  have hn := pattern_not_metric (aleph0_lt_continuum.trans_eq hJ.symm)
  obtain ⟨j⟩ : Nonempty J := mk_ne_zero_iff.mp (by rw [hJ]; exact continuum_ne_zero)
  let d := ((MonoidHom.fst Label Label).comp label).comp (project (loop j))
  obtain ⟨x, hx⟩ := orbit_strong.tag_onto (fun _ : J ↦ Multiplicative.ofAdd 1)
  have hx' : d x = Multiplicative.ofAdd 1 := congrFun hx j
  obtain ⟨D, hc, hD⟩ := exists_countable_dense (Edge J → label.ker)
  have h := pattern_system (J := J)
  refine ⟨pattern label J, inferInstance, ⟨h.unique⟩, h.notCompact (loop j),
    inferInstance, hn, h.notCountable (loop j), h.notAbelian (loop j),
    h.notTorsion d hx', h.compactOpen, ?_⟩
  apply h.notCDH d hx' (hc.image includeKernel) (hd.dense_image continuous_includeKernel hD)
  rintro _ ⟨a, _, rfl⟩
  exact congrArg Prod.fst (MonoidHom.mem_ker.mp (a (loop j)).property)

/-- The nonmetrizable homeomorphism profile TBE-OP-6177. -/
theorem nonmetrizableProfile : HomeomorphismProfile00000110011100001101000 :=
  pattern_profile (mk_ord_toType 𝔠)

/-- No countable family distinguishes all coordinate maps when the well-order
has more than continuum many points. -/
theorem pattern_not_separable [WellFoundedLT J] (hJ : 𝔠 < #J) :
    ¬ SeparableSpace (pattern label J) := by
  intro hs
  obtain ⟨D, hc, hd⟩ := exists_countable_dense (pattern label J)
  let f := fun (j : J) (x : pattern label J) ↦ pt (x.val (loop j)) false
  have hf (j : J) : Continuous (f j) := pattern_system.coord_continuous (loop j) false
  have hinj : Function.Injective (fun j (x : D) ↦ f j x.val) := by
    intro i j he
    have he' : f i = f j := Continuous.ext_on hd (hf i) (hf j)
      fun x hx ↦ congrFun he ⟨x, hx⟩
    exact orbit_strong.tag_separates fun x ↦ congrArg (fun a ↦ (label a).1)
      (coord_injective false (congrFun he' x))
  apply hJ.not_ge
  apply (mk_le_of_injective hinj).trans
  rw [mk_arrow, lift_id, lift_id, mk_complex]
  exact (power_le_power_left continuum_ne_zero
    (le_aleph0_iff_set_countable.mpr hc)).trans_eq continuum_power_aleph0

/-- On a longer well-order the subgroup is nonseparable. The definition of
countable dense homogeneity then holds since there are no countable dense sets. -/
theorem longer_pattern_profile [WellFoundedLT J] (hJ : 𝔠 < #J) :
    HomeomorphismProfile00000110011100101101000 := by
  have hcard := aleph0_lt_continuum.trans hJ
  have : Infinite J := infinite_iff.mpr hcard.le
  obtain ⟨j⟩ := (inferInstance : Nonempty J)
  let d := ((MonoidHom.fst Label Label).comp label).comp (project (loop j))
  obtain ⟨x, hx⟩ := orbit_strong.tag_onto (fun _ : J ↦ Multiplicative.ofAdd 1)
  have hx' : d x = Multiplicative.ofAdd 1 := congrFun hx j
  have h := pattern_system (J := J)
  refine ⟨pattern label J, inferInstance, ⟨h.unique⟩, h.notCompact (loop j),
    inferInstance, pattern_not_metric hcard, h.notCountable (loop j), h.notAbelian (loop j),
    h.notTorsion d hx', h.compactOpen, ⟨?_⟩⟩
  intro D _ hc hd _ _
  exact (pattern_not_separable hJ ⟨D, hc, hd⟩).elim

/-- The nonseparable homeomorphism profile TBE-OP-6181. -/
theorem nonseparableProfile : HomeomorphismProfile00000110011100101101000 :=
  longer_pattern_profile ((cantor 𝔠).trans_eq (mk_ord_toType _).symm)

end TopologyByExample.OpenProblems.Solutions.TbeOp2656
