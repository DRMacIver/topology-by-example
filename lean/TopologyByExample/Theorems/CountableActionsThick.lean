/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RigidCubeQuotient.Puncture
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
import TopologyByExample.Theorems.CompactHausdorffCore

/-!
# Attaching large rigid continua along an invariant set

We attach a copy of a large rigid continuum at every point of a closed
totally disconnected set with empty interior. If the original space is
compact metrizable, its copy is recognisable from the cardinalities of
open neighbourhoods. The punctured attached copies are connected, so a
homeomorphism must act on the attaching set and permute the attached copies
accordingly. Rigidity then determines it everywhere.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology TopologicalSpace Cardinal
open scoped Cardinal

namespace TopologyByExample.Thickening

open RigidCubeQuotient (Continuum endpoints Coord)

/-- The common attachment coordinate in the large continuum. -/
abbrev root : Continuum := RigidCubeQuotient.Puncture.origin

/-- The sites in a space at which to attach large rigid continua. -/
structure Data (X : Type) [TopologicalSpace X] where
  /-- Locations of the attachments. -/
  sites : Set X
  /-- The attachment sites form a closed set. -/
  closed : IsClosed sites
  /-- The other points are dense. -/
  dense : Dense sitesᶜ
  /-- At least one copy is attached. -/
  nonempty : sites.Nonempty
  /-- The sites contain no nontrivial connected subspace. -/
  td : IsTotallyDisconnected sites
  /-- Every homeomorphism permutes the sites. -/
  invariant : ∀ e : X ≃ₜ X, MapsTo e sites sites

/-- Every nonempty open piece of the rigid continuum has more than continuum
many points, by varying marker rows beyond a finite set of coordinates. -/
theorem large_open {U : Set Continuum} (hu : IsOpen U) (hn : U.Nonempty) : 𝔠 < #U := by
  classical
  obtain ⟨y, hy⟩ := hn
  obtain ⟨x, rfl⟩ := endpoints.surjective_proj y
  have h := (hu.preimage endpoints.continuous_proj).mem_nhds
    (show x ∈ endpoints.proj ⁻¹' U from hy)
  rw [nhds_pi] at h
  obtain ⟨s, t, ht, hs⟩ := Filter.mem_pi'.mp h
  let v (a : RigidCellLabels.CellIndex) (i : Coord) : unitInterval :=
    if i ∈ s then x i else if ∃ n, i = .inl (a, n) then 1 else 0
  have hv (a) : endpoints.proj (v a) ∈ U := by
    apply hs
    intro i hi
    rw [show v a i = x i from ite_eq_left hi]
    exact mem_of_mem_nhds (ht i)
  refine RigidCubeQuotient.continuum_lt_index.trans_le
    (mk_le_of_injective (f := fun a ↦ (⟨endpoints.proj (v a), hv a⟩ : U)) ?_)
  intro a b he
  let k : ℕ → Coord := fun n ↦ .inl (a, n)
  have hi : Injective k := by intro i j hij; simpa [k] using hij
  obtain ⟨n, hn⟩ := (s.finite_toSet.preimage hi.injOn).exists_notMem
  have hn' : (Sum.inl (a, n) : Coord) ∉ s := hn
  have eq := endpoints.row (x := v a) (y := v b) (congrArg Subtype.val he) a n
  by_contra hab
  simp [v, hn', hab] at eq

namespace Data

variable {X : Type} [TopologicalSpace X] (A : Data X)

/-- A copy of X, with a copy of the large continuum over each site. -/
abbrev Space := {z : X × Continuum // z.1 ∈ A.sites ∨ z.2 = root}

/-- The inclusion of the original space at the attachment coordinate. -/
def core (x : X) : A.Space := ⟨(x, root), Or.inr rfl⟩

/-- One copy of the attached continuum. -/
def fibre {s : X} (hs : s ∈ A.sites) (k : Continuum) : A.Space := ⟨(s, k), Or.inl hs⟩

instance : Nonempty A.Space := ⟨A.core A.nonempty.choose⟩

instance [CompactSpace X] : CompactSpace A.Space :=
  isCompact_iff_compactSpace.mp
    (((A.closed.preimage continuous_fst).union
      (isClosed_eq continuous_snd continuous_const)).isCompact)

/-- The original inclusion is continuous. -/
theorem continuous_core : Continuous A.core :=
  (continuous_id.prodMk continuous_const).subtype_mk _

/-- The fibre inclusion is continuous. -/
theorem continuous_fibre {s : X} (hs : s ∈ A.sites) : Continuous (A.fibre hs) :=
  (continuous_const.prodMk continuous_id).subtype_mk _

/-- Projection onto the original space is continuous. -/
theorem first : Continuous (fun z : A.Space ↦ z.val.1) :=
  continuous_fst.comp continuous_subtypeVal

/-- Projection onto the large continuum is continuous. -/
theorem second : Continuous (fun z : A.Space ↦ z.val.2) :=
  continuous_snd.comp continuous_subtypeVal

/-- The projection onto the large continuum prevents separability. -/
theorem not_separable : ¬SeparableSpace A.Space := by
  intro h
  have hs : Surjective (fun z : A.Space ↦ z.val.2) :=
    fun k ↦ ⟨A.fibre A.nonempty.choose_spec k, rfl⟩
  exact Continuum.not_separableSpace (hs.denseRange.separableSpace A.second)

/-- The attached space is a subspace of a Hausdorff product. -/
theorem hausdorff (h : MetrizableSpace X) : T2Space A.Space := by
  have : T2Space X := inferInstance
  infer_instance

/-- This compact space cannot be metrizable. -/
theorem not_metrizable [CompactSpace X] : ¬MetrizableSpace A.Space := by
  intro h
  exact A.not_separable (isSeparable_univ_iff.mp isCompact_univ.isSeparable)

/-- Each attached continuum meets the original connected space. -/
theorem connected (h : PreconnectedSpace X) : PreconnectedSpace A.Space := by
  have := Continuum.pathConnected
  have hc := isPreconnected_range A.continuous_core
  constructor
  apply isPreconnected_of_forall (A.core A.nonempty.choose)
  rintro ⟨⟨x, k⟩, hx | hk⟩ _
  · refine ⟨range A.core ∪ range (A.fibre hx), subset_univ _,
      Or.inl (mem_range_self _), Or.inr (mem_range_self k),
      hc.union (A.core x) (mem_range_self _) ⟨root, rfl⟩
        (isPreconnected_range (A.continuous_fibre hx))⟩
  change k = root at hk
  subst k
  exact ⟨_, subset_univ _, mem_range_self _, mem_range_self x, hc⟩

/-- The action on the first coordinate extended over all attached copies. -/
def extend (f : X ≃ₜ X) : A.Space ≃ₜ A.Space where
  toFun z := ⟨(f z.val.1, z.val.2), z.property.imp_left (fun h ↦ A.invariant f h)⟩
  invFun z := ⟨(f.symm z.val.1, z.val.2), z.property.imp_left (fun h ↦ A.invariant f.symm h)⟩
  left_inv _ := Subtype.ext (Prod.ext (f.symm_apply_apply _) rfl)
  right_inv _ := Subtype.ext (Prod.ext (f.apply_symm_apply _) rfl)
  continuous_toFun := ((f.continuous.comp A.first).prodMk A.second).subtype_mk _
  continuous_invFun := ((f.symm.continuous.comp A.first).prodMk A.second).subtype_mk _

private theorem away_connected : IsPreconnected ({root}ᶜ : Set Continuum) := by
  have : InjectivelyPathConnectedSpace RigidCubeQuotient.Puncture.X :=
    RigidCubeQuotient.Puncture.injectivelyPathConnectedSpace
  exact isPreconnected_iff_preconnectedSpace.mpr
    (inferInstanceAs (PreconnectedSpace RigidCubeQuotient.Puncture.X))

private theorem away_dense : Dense ({root}ᶜ : Set Continuum) := by
  apply dense_iff_inter_open.mpr
  intro U hu hn
  by_contra he
  have hs : U ⊆ {root} := fun k hk ↦ by_contra fun hm ↦ he ⟨k, hk, hm⟩
  have := ((finite_singleton _).subset hs).to_subtype
  exact (large_open hu hn).not_ge
    ((mk_le_aleph0_iff.mpr inferInstance).trans aleph0_lt_continuum.le)

variable [CompactSpace X] [MetrizableSpace X]

private theorem small :
    #{z : A.Space | z.val.1 ∉ A.sites} ≤ 𝔠 := by
  let U := {z : A.Space | z.val.1 ∉ A.sites}
  have he (z : U) : z.val.val.2 = root := z.val.property.resolve_left z.property
  have hi : Injective (fun z : U ↦ z.val.val.1) :=
    fun a b h ↦ Subtype.ext (Subtype.ext (Prod.ext h ((he a).trans (he b).symm)))
  exact (mk_le_of_injective hi).trans CompactHausdorff.secondCountable_t0_cardinalityAtMostContinuum

private theorem core_second (g : A.Space ≃ₜ A.Space) (x : X) :
    (g (A.core x)).val.2 = root := by
  let p (y : X) := (g (A.core y)).val.2
  have hp : Continuous p := A.second.comp (g.continuous.comp A.continuous_core)
  suffices h : EqOn p (fun _ ↦ root) A.sitesᶜ from
    h.closure hp continuous_const (A.dense x)
  intro y hy
  change (g (A.core y)).val.2 = root
  by_contra hn
  let U := {z : A.Space | z.val.1 ∉ A.sites}
  have hu : IsOpen U := A.closed.isOpen_compl.preimage A.first
  have hs := (g (A.core y)).property.resolve_right hn
  let W := A.fibre hs ⁻¹' (g '' U)
  have hw : IsOpen W := (g.isOpenMap U hu).preimage (A.continuous_fibre hs)
  have hne : W.Nonempty := ⟨(g (A.core y)).val.2, A.core y, hy, Subtype.ext rfl⟩
  let f (w : W) : ↥(g '' U) := ⟨A.fibre hs w.val, w.property⟩
  have hf : Injective f := fun a b he ↦ Subtype.ext
    (congrArg (fun z : ↥(g '' U) ↦ z.val.val.2) he)
  exact (large_open hw hne).not_ge ((mk_le_of_injective hf).trans (mk_image_le.trans A.small))

private theorem core_image (g : A.Space ≃ₜ A.Space) (x : X) :
    g (A.core x) = A.core (g (A.core x)).val.1 :=
  Subtype.ext (Prod.ext rfl (A.core_second g x))

/-- Restriction of any self-homeomorphism to the original space. -/
def restrict (g : A.Space ≃ₜ A.Space) : X ≃ₜ X where
  toFun x := (g (A.core x)).val.1
  invFun x := (g.symm (A.core x)).val.1
  left_inv x := by
    dsimp only
    rw [← A.core_image, g.symm_apply_apply]
    rfl
  right_inv x := by
    dsimp only
    rw [← A.core_image, g.apply_symm_apply]
    rfl
  continuous_toFun := A.first.comp (g.continuous.comp A.continuous_core)
  continuous_invFun := A.first.comp (g.symm.continuous.comp A.continuous_core)

private theorem fibre_first (g : A.Space ≃ₜ A.Space) {s : X} (hs : s ∈ A.sites)
    (k : Continuum) : (g (A.fibre hs k)).val.1 = A.restrict g s := by
  let p (u : Continuum) := (g (A.fibre hs u)).val.1
  have hp : Continuous p := A.first.comp (g.continuous.comp (A.continuous_fibre hs))
  have hm : p '' {root}ᶜ ⊆ A.sites := by
    rintro _ ⟨u, hu, rfl⟩
    refine (g (A.fibre hs u)).property.resolve_right (fun h ↦ hu ?_)
    have hg : g (A.fibre hs u) = A.core (p u) := Subtype.ext (Prod.ext rfl h)
    have hh := A.core_second g.symm (p u)
    rw [← hg, g.symm_apply_apply] at hh
    exact hh
  have hd := A.td _ (closure_minimal hm A.closed)
    (away_connected.image p hp.continuousOn).closure
  have hmem (u : Continuum) : p u ∈ closure (p '' {root}ᶜ) :=
    image_closure_subset_closure_image hp (mem_image_of_mem _ (away_dense u))
  exact hd (hmem k) (hmem root)

private theorem fibre_image (g : A.Space ≃ₜ A.Space) {s : X} (hs : s ∈ A.sites)
    (k : Continuum) :
    g (A.fibre hs k) = A.fibre (A.invariant (A.restrict g) hs) (g (A.fibre hs k)).val.2 :=
  Subtype.ext (Prod.ext (A.fibre_first g hs k) rfl)

private def onFibre (g : A.Space ≃ₜ A.Space) {s : X} (hs : s ∈ A.sites) :
    Continuum ≃ₜ Continuum :=
  let ht := A.invariant (A.restrict g) hs
  { toFun k := (g (A.fibre hs k)).val.2
    invFun k := (g.symm (A.fibre ht k)).val.2
    left_inv k := by
      dsimp only
      rw [← A.fibre_image, g.symm_apply_apply]
      rfl
    right_inv k := by
      have he : g.symm (A.fibre ht k) = A.fibre hs (g.symm (A.fibre ht k)).val.2 :=
        Subtype.ext (Prod.ext
          ((A.fibre_first g.symm ht k).trans ((A.restrict g).symm_apply_apply s)) rfl)
      dsimp only
      rw [← he, g.apply_symm_apply]
      rfl
    continuous_toFun := A.second.comp (g.continuous.comp (A.continuous_fibre hs))
    continuous_invFun := A.second.comp (g.symm.continuous.comp (A.continuous_fibre ht)) }

/-- Every homeomorphism acts on the first coordinate alone. -/
theorem extend_restrict (g : A.Space ≃ₜ A.Space) : A.extend (A.restrict g) = g := by
  apply Homeomorph.ext
  rintro ⟨⟨s, k⟩, hs | hk⟩
  · exact Subtype.ext (Prod.ext (A.fibre_first g hs k).symm
      (DFunLike.congr_fun (Continuum.rigid.out (A.onFibre g hs)) k).symm)
  change k = root at hk
  subst k
  exact (A.core_image g s).symm

/-- Extension identifies the full groups as abstract groups. -/
def action : (X ≃ₜ X) ≃* (A.Space ≃ₜ A.Space) where
  toFun := A.extend
  invFun := A.restrict
  left_inv _ := Homeomorph.ext fun _ ↦ rfl
  right_inv := A.extend_restrict
  map_mul' _ _ := Homeomorph.ext fun _ ↦ rfl

/-- Finiteness of the group is unchanged. -/
theorem finiteGroup_iff : FiniteHomeomorphismGroup A.Space ↔ FiniteHomeomorphismGroup X :=
  ⟨fun h ↦ ⟨@Finite.of_equiv _ _ h.out A.action.symm.toEquiv⟩,
    fun h ↦ ⟨@Finite.of_equiv _ _ h.out A.action.toEquiv⟩⟩

/-- Countability of the group is unchanged. -/
theorem countableGroup_iff :
    CountableHomeomorphismGroup A.Space ↔ CountableHomeomorphismGroup X :=
  ⟨fun h ↦ ⟨@Countable.of_equiv _ _ h.out A.action.symm.toEquiv⟩,
    fun h ↦ ⟨@Countable.of_equiv _ _ h.out A.action.toEquiv⟩⟩

/-- Rigidity passes in both directions. -/
theorem rigid_iff : RigidSpace A.Space ↔ RigidSpace X := by
  constructor
  · intro h
    refine ⟨fun f ↦ Homeomorph.ext fun x ↦ ?_⟩
    exact congrArg (fun g : A.Space ≃ₜ A.Space ↦ (g (A.core x)).val.1) (h.out (A.extend f))
  intro h
  refine ⟨fun g ↦ ?_⟩
  rw [← A.extend_restrict g, h.out (A.restrict g)]
  exact Homeomorph.ext fun _ ↦ rfl

/-- Commutativity passes in both directions. -/
theorem abelian_iff : AbelianHomeomorphismGroup A.Space ↔ AbelianHomeomorphismGroup X := by
  constructor
  · intro h
    refine ⟨fun f g ↦ Homeomorph.ext fun x ↦ ?_⟩
    exact congrArg (fun u : A.Space ≃ₜ A.Space ↦ (u (A.core x)).val.1)
      (h.out (A.extend f) (A.extend g))
  intro h
  refine ⟨fun f g ↦ ?_⟩
  rw [← A.extend_restrict f, ← A.extend_restrict g]
  exact congrArg A.extend (h.out (A.restrict f) (A.restrict g))

/-- Periodicity passes in both directions. -/
theorem torsion_iff : TorsionHomeomorphismGroup A.Space ↔ TorsionHomeomorphismGroup X := by
  constructor
  · intro h
    refine ⟨fun f ↦ ?_⟩
    obtain ⟨k, hk, he⟩ := h.out (A.extend f)
    have hs : Semiconj A.core f (A.extend f) := fun _ ↦ rfl
    refine ⟨k, hk, funext fun x ↦ ?_⟩
    have ht : A.core (f^[k] x) = A.core x :=
      (hs.iterate_right k x).trans (congrFun he (A.core x))
    exact congrArg (fun z : A.Space ↦ z.val.1) ht
  intro h
  refine ⟨fun g ↦ ?_⟩
  let f := A.restrict g
  obtain ⟨k, hk, he⟩ := h.out f
  rw [← A.extend_restrict g]
  have hs : Semiconj (fun z : A.Space ↦ z.val.1) (A.extend f) f := fun _ ↦ rfl
  have ht : Semiconj (fun z : A.Space ↦ z.val.2) (A.extend f) id := fun _ ↦ rfl
  refine ⟨k, hk, funext fun z ↦ Subtype.ext (Prod.ext ?_ ?_)⟩
  · exact (hs.iterate_right k z).trans (congrFun he z.val.1)
  exact (ht.iterate_right k z).trans (congrFun (iterate_id k) z.val.2)

/-- Every fixed point projects to one in the original space, and conversely. -/
theorem fixed_iff :
    HomeomorphismFixedPointProperty A.Space ↔ HomeomorphismFixedPointProperty X := by
  constructor
  · intro h
    refine ⟨fun f ↦ ?_⟩
    obtain ⟨z, hz⟩ := h.out (A.extend f)
    exact ⟨z.val.1, congrArg (fun w : A.Space ↦ w.val.1) hz⟩
  intro h
  refine ⟨fun g ↦ ?_⟩
  obtain ⟨x, hx⟩ := h.out (A.restrict g)
  exact ⟨A.core x, by rw [← A.extend_restrict g]; exact congrArg A.core hx⟩

/-- Different coordinates in the large continuum give different orbits. -/
theorem not_finite_orbits : ¬FinitelyManyOrbitsSpace A.Space := by
  intro h
  obtain ⟨S, hs, hc⟩ := finitelyManyOrbitsSpace_iff_exists_finite_set.mp h
  have hf : (univ : Set Continuum).Finite := by
    refine (hs.image (fun z ↦ z.val.2)).subset fun k _ ↦ ?_
    obtain ⟨z, hz, g, hg⟩ := hc (A.fibre A.nonempty.choose_spec k)
    rw [← A.extend_restrict g] at hg
    exact ⟨z, hz, congrArg (fun w : A.Space ↦ w.val.2) hg⟩
  have := finite_univ_iff.mp hf
  exact Continuum.not_separableSpace inferInstance

end Data

end TopologyByExample.Thickening
