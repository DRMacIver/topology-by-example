/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FiniteNorm.Iterand
public import TopologyByExample.Forcing.PartitionForcing.SouslinLimit
import all TopologyByExample.Forcing.Examples.DominatingNumberBase
import TopologyByExample.Forcing.Internal.Selector
import TopologyByExample.Forcing.PPoint.LimitDense
import TopologyByExample.Forcing.ProperPreservation.Model

/-!
# The ground reals stay unbounded in countable support iterations

Almost bounding posets keep all unbounded families of functions. Consider a countable support
iteration of proper posets such that the functions of the first model are unbounded in the
extensions at all stages before a limit stage. Then they are unbounded in the extension at this
stage: a function `h` which dominates all functions in a countable elementary submodel exceeds
each name infinitely often below a condition given by a fusion. So the functions of the first
model are unbounded at all stages of a countable support iteration of proper almost bounding
posets.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.FiniteNorm

open TransitiveModel PPointLimit PPointLimit.Setup PartitionForcing

/-! ### Conditions which make a function exceed a name -/

section Exceeds

variable {V : Set ZFSet.{u}} [TransitiveModel V] {Q : ForcingPoset V}
  {D F f g h k m p q s t v : ZFSet.{u}}

/-- The condition decides the value of the named function at some number beyond `m` to be less than
the value of `h`. -/
def Below (D h m t : ZFSet.{u}) : Prop :=
  ∃ n ∈ ZFSet.omega.{u}, m ⊆ n ∧ ∃ x ∈ ZFSet.omega.{u}, ∃ y ∈ ZFSet.omega.{u},
    ZFSet.pair t (ZFSet.pair n x) ∈ D ∧ ZFSet.pair n y ∈ h ∧ x ∈ y

/-- Below `q` the function `h` exceeds the named function infinitely often. -/
def Exceeds (Q : ForcingPoset V) (D h q : ZFSet.{u}) : Prop :=
  ∀ m ∈ ZFSet.omega.{u}, ∀ s ∈ Q.P, Q.Le s q → ∃ t ∈ Q.P, Q.Le t s ∧ Below D h m t

private theorem pair_apply_omega (hf : ZFSet.IsFunc ZFSet.omega ZFSet.omega f)
    (hm : m ∈ ZFSet.omega) : ZFSet.pair m (apply f m) ∈ f :=
  pair_apply_mem (isFunction_of_isFunc hf) ((dom_eq_of_isFunc hf).symm ▸ hm)

private theorem mem_or_subset (hm : m ∈ ZFSet.omega.{u}) (hk : k ∈ ZFSet.omega.{u}) :
    m ∈ k ∨ k ⊆ m := by
  obtain ⟨a, rfl⟩ := mem_omega_iff.mp hm
  obtain ⟨b, rfl⟩ := mem_omega_iff.mp hk
  exact (lt_or_ge a b).imp zfNat_mem_iff.mpr zfNat_subset_iff.mpr

/-- A family of functions is unbounded in the extension if below each condition some member of it
exceeds a given name infinitely often. -/
theorem isUnboundedIn_of_exceeds {N : CTM.{u}} {Q : ForcingPoset N.carrier} (hF : F ∈ N.carrier)
    (hFs : F ⊆ omegaFunsIn N.carrier)
    (h : ∀ p ∈ Q.P, ∀ D, Table Q p ZFSet.omega D → ∃ h ∈ F, ∃ q, Q.Le q p ∧ Exceeds Q D h q)
    {G : Set ZFSet.{u}} (hG : IsGeneric Q G) : IsUnboundedIn (N.extend Q hG).carrier F := by
  have hω : ZFSet.omega.{u} ∈ N.carrier := omega_mem
  have hP := Q.P_mem
  have hle := definable_le Q
  refine ⟨fun g hg ↦ mem_omegaFunsIn.mpr ⟨subset_genericExtension _ hG.one_mem
    (mem_omegaFunsIn.mp (hFs hg)).1, (mem_omegaFunsIn.mp (hFs hg)).2⟩, fun f hf ↦ ?_⟩
  obtain ⟨hf, hfun⟩ := mem_omegaFunsIn.mp hf
  obtain ⟨p, hp, D, hD, hs⟩ := exists_table hG hω hf hfun
  have hDm := hD.mem
  obtain ⟨q, hq, ⟨g, hg, hgq⟩, -⟩ := hG.meets_definable_denseBelow hp
    (Q := fun q ↦ ∃ g ∈ F, Exceeds Q D g q) (by unfold Exceeds Below; zfdef [hle])
    fun v hv hvp ↦ by
      obtain ⟨g, hg, q, hq, h⟩ := h v hv D (hD.below hvp)
      exact ⟨q, hq.mem_left, hq, g, hg, h⟩
  refine ⟨g, hg, fun ⟨m, hm, hle'⟩ ↦ ?_⟩
  have hgm := trans hF hg
  have hmV := trans hω hm
  obtain ⟨t, ht, ⟨n, hn, hmn, x, hx, y, hy, h1, h2, hxy⟩, -⟩ := hG.meets_definable_denseBelow hq
    (Q := fun t ↦ Below D g m t) (by unfold Below; zfdef) fun v hv hvq ↦ by
      obtain ⟨t, ht, htv, h⟩ := hgq m hm v hv hvq
      exact ⟨t, ht, htv, h⟩
  have := hle' n hn hmn
  rw [apply_eq_of_mem (isFunction_of_isFunc (mem_omegaFunsIn.mp (hFs hg)).2) h2,
    apply_eq_of_mem (isFunction_of_isFunc hfun) (hs t ht _ h1)] at this
  exact ZFSet.mem_irrefl x (this hxy)

/-- **Almost bounding posets.** An almost bounding poset keeps all unbounded families. -/
theorem AlmostBounding.isUnboundedIn {N : CTM.{u}} {Q : ForcingPoset N.carrier}
    (hQ : AlmostBounding N.carrier Q) (hF : F ∈ N.carrier) (hu : IsUnboundedIn N.carrier F)
    {G : Set ZFSet.{u}} (hG : IsGeneric Q G) : IsUnboundedIn (N.extend Q hG).carrier F := by
  refine isUnboundedIn_of_exceeds hF hu.1 (fun p hp D hD ↦ ?_) hG
  have hω : ZFSet.omega.{u} ∈ N.carrier := omega_mem
  obtain ⟨g, hg, hA⟩ := hQ p hp D hD
  obtain ⟨h, hh, hgh⟩ := hu.2 g hg
  obtain ⟨hgV, hgf⟩ := mem_omegaFunsIn.mp hg
  obtain ⟨hhV, hhf⟩ := mem_omegaFunsIn.mp (hu.1 hh)
  let A := ZFSet.sep (fun n ↦ ∃ x ∈ ZFSet.omega.{u}, ∃ y ∈ ZFSet.omega.{u}, ZFSet.pair n x ∈ g ∧
    ZFSet.pair n y ∈ h ∧ x ∈ y) ZFSet.omega
  have hAV : A ∈ N.carrier := sep_mem_of_definable (by zfdef) hω
  obtain ⟨q, hq, hd⟩ := hA A hAV ⟨ZFSet.sep_subset, fun m hm ↦ by
    by_contra hno
    refine hgh ⟨_, ZFSet.omega_succ hm, fun n hn hmn ↦ ?_⟩
    refine (mem_or_subset (apply_mem_codomain hgf hn) (apply_mem_codomain hhf hn)).resolve_left
      fun hlt ↦ hno ⟨n, ZFSet.mem_sep.mpr ⟨hn, _, apply_mem_codomain hgf hn, _,
        apply_mem_codomain hhf hn, pair_apply_omega hgf hn, pair_apply_omega hhf hn, hlt⟩,
        hmn (ZFSet.mem_insert _ _)⟩⟩
  refine ⟨h, hh, q, hq, fun m hm s _ hs ↦ ?_⟩
  obtain ⟨t, ht, n, hnA, hmn, x, hx, hxg⟩ := hd m hm s hs
  obtain ⟨hn, z, hz, y, hy, hgz, hhy, hzy⟩ := ZFSet.mem_sep.mp hnA
  rw [apply_eq_of_mem (isFunction_of_isFunc hgf) hgz] at hxg
  have hxω := (hD.sub _ _ _ hx).2.2
  exact ⟨t, ht.mem_left, ht, n, hn, (isOrdinal_omega.mem hn).isTransitive _ hmn, x, hxω, y, hy, hx,
    hhy, (mem_or_subset hxω hy).resolve_right fun h' ↦ ZFSet.mem_irrefl z (hxg (h' hzy))⟩

end Exceeds

/-! ### A function which dominates a countable set of functions -/

/-- A countable set of functions is dominated by one function. -/
theorem exists_dominating {V : Set ZFSet.{u}} [TransitiveModel V] {C : ZFSet.{u}} (hC : C ∈ V)
    (hc : IsCountableIn V C) (hs : C ⊆ omegaFunsIn V) :
    ∃ h ∈ omegaFunsIn V, ∀ g ∈ C, EventuallyLe g h := by
  have hω : ZFSet.omega.{u} ∈ V := omega_mem
  obtain ⟨e, he, hinj⟩ := hc
  -- The value at `n` bounds the values of the functions with number less than `n`.
  obtain ⟨h, hh, hhf, hhs⟩ := exists_selector_of_definable (M := V) hω hω
    (P := fun n y ↦ ∀ g ∈ C, ∀ i ∈ n, ZFSet.pair g i ∈ e → ∀ x ∈ ZFSet.omega.{u},
      ZFSet.pair n x ∈ g → x ⊆ y) (by zfdef) fun n hn ↦ by
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    suffices h : ∀ m : ℕ, ∃ y ∈ ZFSet.omega.{u}, ∀ g ∈ C, ∀ i ∈ zfNat.{u} m, ZFSet.pair g i ∈ e →
      ∀ x ∈ ZFSet.omega.{u}, ZFSet.pair (zfNat n) x ∈ g → x ⊆ y from h n
    intro m
    induction m with
    | zero => exact ⟨∅, ZFSet.omega_zero, fun _ _ i hi ↦ (ZFSet.notMem_empty i hi).elim⟩
    | succ m ih =>
      obtain ⟨y, hy, ih⟩ := ih
      by_cases h : ∃ g ∈ C, ZFSet.pair g (zfNat m) ∈ e
      · obtain ⟨g, hg, hgm⟩ := h
        have hgf := (mem_omegaFunsIn.mp (hs hg)).2
        obtain ⟨a, rfl⟩ := mem_omega_iff.mp hy
        obtain ⟨b, hb⟩ := mem_omega_iff.mp (apply_mem_codomain hgf (zfNat_mem_omega n))
        refine ⟨zfNat (max a b), zfNat_mem_omega _, fun g' hg' i hi hgi x hx hxg ↦ ?_⟩
        rcases ZFSet.mem_insert_iff.mp hi with rfl | hi
        · obtain rfl := hinj.2 _ hg _ hg' _ (zfNat_mem_omega m) hgm hgi
          rw [← apply_eq_of_mem (isFunction_of_isFunc hgf) hxg, hb]
          exact zfNat_subset_iff.mpr (le_max_right a b)
        · exact fun z hz ↦ zfNat_subset_iff.mpr (le_max_left a b) (ih g' hg' i hi hgi x hx hxg hz)
      · refine ⟨y, hy, fun g' hg' i hi hgi ↦ ?_⟩
        rcases ZFSet.mem_insert_iff.mp hi with rfl | hi
        exacts [(h ⟨g', hg', hgi⟩).elim, ih g' hg' i hi hgi]
  refine ⟨h, mem_omegaFunsIn.mpr ⟨hh, hhf⟩, fun g hg ↦ ?_⟩
  have hgf := (mem_omegaFunsIn.mp (hs hg)).2
  obtain ⟨i, hi, -⟩ := hinj.1.2 g hg
  have hiω := (ZFSet.pair_mem_prod.mp (hinj.1.1 hi)).2
  exact ⟨_, ZFSet.omega_succ hiω, fun n hn hin ↦ hhs n hn g hg i (hin (ZFSet.mem_insert _ _)) hi _
    (apply_mem_codomain hgf hn) (pair_apply_omega hgf hn)⟩

/-! ### Limit stages -/

section Limit

/-- Below `s` and compatibly with the prefix `v` the named function takes a value less than the
value of `g` beyond `m`. -/
def Drops {V : Set ZFSet.{u}} [TransitiveModel V] (Q : ForcingPoset V) (D k s g m v : ZFSet.{u}) :
    Prop :=
  ∃ r ∈ Q.P, Q.Le r s ∧ Q.Le v (restrict r k) ∧ Below D g m r

/-- Densely below the prefix `v` the function `g` exceeds the named function beyond every number. -/
def Surpass {V : Set ZFSet.{u}} [TransitiveModel V] (Q : ForcingPoset V) (D k s v g : ZFSet.{u}) :
    Prop :=
  ∀ m ∈ ZFSet.omega.{u}, ∀ u ∈ Q.P, u = restrict u k → Q.Le u v →
    ∃ w ∈ Q.P, w = restrict w k ∧ Q.Le w u ∧ Drops Q D k s g m w

/-- The operations for finding conditions and functions inside a submodel. -/
structure DropClosed {V : Set ZFSet.{u}} [TransitiveModel V] (N : ZFSet.{u})
    (Q : ForcingPoset V) (β D : ZFSet.{u}) : Prop where
  first : ClosedSections N Q.P [β, Q.P] fun ν ↦ ν 0 = restrict (ν 0) (ν 1) ∧
    ((∃ g ∈ omegaFunsIn V, Surpass Q D (ν 1) (ν 2) (ν 0) g) ∨ ∀ u ∈ Q.P, u = restrict u (ν 1) →
      Q.Le u (ν 0) → ¬ ∃ g ∈ omegaFunsIn V, Surpass Q D (ν 1) (ν 2) u g)
  level : ClosedSections N (omegaFunsIn V) [β, Q.P, Q.P] fun ν ↦
    Surpass Q D (ν 1) (ν 2) (ν 3) (ν 0)
  second : ClosedSections N Q.P [β, Q.P, omegaFunsIn V, ZFSet.omega] fun ν ↦
    ν 0 = restrict (ν 0) (ν 1) ∧
    (Drops Q D (ν 1) (ν 2) (ν 3) (ν 4) (ν 0) ∨ ∀ u ∈ Q.P, u = restrict u (ν 1) →
      Q.Le u (ν 0) → ¬ Drops Q D (ν 1) (ν 2) (ν 3) (ν 4) u)
  witness : ClosedSections N Q.P [β, Q.P, omegaFunsIn V, ZFSet.omega, Q.P] fun ν ↦
    Q.Le (ν 0) (ν 2) ∧ Q.Le (ν 5) (restrict (ν 0) (ν 1)) ∧ Below D (ν 3) (ν 4) (ν 0)

/-- A single parameter makes all operations available. -/
theorem exists_dropCode {V : Set ZFSet.{u}} [TransitiveModel V] {Q : ForcingPoset V}
    {β D : ZFSet.{u}} (hβ : β ∈ V) (hD : D ∈ V) :
    ∃ C ∈ V, ∀ θ N, Model V θ N → C ∈ N → DropClosed N Q β D := by
  have hP := Q.P_mem
  have hO := omegaFunsIn_mem (M := V)
  have hω : ZFSet.omega.{u} ∈ V := omega_mem
  have hle := definable_le Q
  obtain ⟨T₁, h₁, hT₁⟩ := code_sections (V := V) (domains := [β, Q.P]) hP
    (by simp [hβ, hP]) (R := fun ν ↦ ν 0 = restrict (ν 0) (ν 1) ∧
    ((∃ g ∈ omegaFunsIn V, Surpass Q D (ν 1) (ν 2) (ν 0) g) ∨ ∀ u ∈ Q.P, u = restrict u (ν 1) →
      Q.Le u (ν 0) → ¬ ∃ g ∈ omegaFunsIn V, Surpass Q D (ν 1) (ν 2) u g))
    (by unfold Surpass Drops Below; zfdef [hle])
  obtain ⟨T₂, h₂, hT₂⟩ := code_sections (V := V) (domains := [β, Q.P, Q.P]) hO
    (by simp [hβ, hP]) (R := fun ν ↦ Surpass Q D (ν 1) (ν 2) (ν 3) (ν 0))
    (by unfold Surpass Drops Below; zfdef [hle])
  obtain ⟨T₃, h₃, hT₃⟩ := code_sections (V := V) (domains := [β, Q.P, omegaFunsIn V, ZFSet.omega])
    hP (by simp [hβ, hP, hO, hω]) (R := fun ν ↦ ν 0 = restrict (ν 0) (ν 1) ∧
    (Drops Q D (ν 1) (ν 2) (ν 3) (ν 4) (ν 0) ∨ ∀ u ∈ Q.P, u = restrict u (ν 1) →
      Q.Le u (ν 0) → ¬ Drops Q D (ν 1) (ν 2) (ν 3) (ν 4) u))
    (by unfold Drops Below; zfdef [hle])
  obtain ⟨T₄, h₄, hT₄⟩ := code_sections (V := V)
    (domains := [β, Q.P, omegaFunsIn V, ZFSet.omega, Q.P]) hP (by simp [hβ, hP, hO, hω])
    (R := fun ν ↦ Q.Le (ν 0) (ν 2) ∧ Q.Le (ν 5) (restrict (ν 0) (ν 1)) ∧
      Below D (ν 3) (ν 4) (ν 0)) (by unfold Below; zfdef [hle])
  refine ⟨_, pair_mem h₁ (pair_mem h₂ (pair_mem h₃ h₄)), fun θ N hm hN ↦ ?_⟩
  obtain ⟨n₁, hN⟩ := elemSubmodel_pair_proj_mem hm.mem hm.regular hm.elem.2.2 hN
  obtain ⟨n₂, hN⟩ := elemSubmodel_pair_proj_mem hm.mem hm.regular hm.elem.2.2 hN
  obtain ⟨n₃, n₄⟩ := elemSubmodel_pair_proj_mem hm.mem hm.regular hm.elem.2.2 hN
  exact ⟨hT₁ θ N hm n₁, hT₂ θ N hm n₂, hT₃ θ N hm n₃, hT₄ θ N hm n₄⟩

variable {M : CTM.{u}} {κ : ZFSet.{u}} {S : CSIterSpec M κ}
  {β h k s p q D θ N : ZFSet.{u}} {hβ : β ∈ insert κ κ} {hk : k ∈ insert κ κ}
  {G : Set ZFSet.{u}}

/-- In the extension at stage `k`, some function of the first model exceeds infinitely often the
values which can be decided. -/
private theorem exists_surpass (hkb : k ⊆ β) (hD : Table (P S hβ) p ZFSet.omega D)
    (hs : (P S hβ).Le s p) (hG : IsGeneric (P S hk) G) (hg : restrict s k ∈ G)
    (hu : IsUnboundedIn (M.extend _ hG).carrier (omegaFunsIn M.carrier)) :
    ∃ u ∈ G, ∃ g ∈ omegaFunsIn M.carrier, Surpass (P S hβ) D k s u g := by
  have hP := (P S hβ).P_mem
  have hDm := hD.mem
  have hkV := csIter_mem_M S hk
  have hsV : s ∈ M.carrier := trans hP hs.mem_left
  have hω : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have hle := definable_le (P S hβ)
  have hle' := definable_le (P S hk)
  let W := (M.extend _ hG).carrier
  have hVW : M.carrier ⊆ W := subset_genericExtension _ hG.one_mem
  have hPW := hVW hP
  have hLW := hVW (P S hβ).le_mem
  have hDW := hVW hDm
  have hkW := hVW hkV
  have hsW := hVW hsV
  have hGW : genericSet (P S hk) G ∈ W := genericSet_mem_genericExtension _ hG.toIsFilter
  have hgs {t} : t ∈ genericSet (P S hk) G ↔ t ∈ G := mem_genericSet hG.subset
  obtain ⟨f, hf, hff, hfs⟩ := exists_selector_of_definable (M := W) omega_mem omega_mem
    (P := fun n x ↦ ∃ r ∈ (P S hβ).P, ZFSet.pair r s ∈ (P S hβ).le ∧
      restrict r k ∈ genericSet (P S hk) G ∧ ZFSet.pair r (ZFSet.pair n x) ∈ D)
    (by zfdef) fun n hn ↦ by
      have hnV := trans hω hn
      obtain ⟨v, hv, ⟨r, hr, hrs, hvr, x, hx, h⟩, -⟩ := hG.meets_definable_denseBelow hg
        (Q := fun v ↦ ∃ r ∈ (P S hβ).P, (P S hβ).Le r s ∧ (P S hk).Le v (restrict r k) ∧
          ∃ x ∈ ZFSet.omega.{u}, ZFSet.pair r (ZFSet.pair n x) ∈ D) (by zfdef [hle, hle'])
        (fun v hv hvs ↦ by
          obtain ⟨-, he, hcs, -⟩ := csIterConcat_props S hk hβ hkb hv hs.mem_left hvs
          obtain ⟨r, hr, x, h⟩ := hD.dense n hn _ (hcs.trans hs)
          have hrv := csIter_le_restrict S hk hβ hr
          rw [he] at hrv
          exact ⟨_, hrv.mem_left, hrv, r, hr.mem_left, hr.trans hcs, .refl hrv.mem_left, x,
            (hD.sub _ _ _ h).2.2, h⟩)
      exact ⟨x, hx, r, hr, hrs, hgs.mpr (hG.upward hv hvr.mem_right hvr), h⟩
  obtain ⟨g, hg', hgf⟩ := hu.2 f (mem_omegaFunsIn.mpr ⟨hf, hff⟩)
  obtain ⟨hgV, hgfun⟩ := mem_omegaFunsIn.mp hg'
  obtain ⟨u, hu, -, hd⟩ := simultaneous_dense hG hG.one_mem hω
    (R := fun m v ↦ ∃ r ∈ (P S hβ).P, (P S hβ).Le r s ∧ (P S hk).Le v (restrict r k) ∧
      Below D g m r) (by unfold Below; zfdef [hle, hle'])
    (fun x _ t ⟨r, hr, hrs, htr, h⟩ v hv ↦ ⟨r, hr, hrs, hv.trans htr, h⟩) (fun m hm ↦ by
      by_contra hno
      refine hgf ⟨m, hm, fun n hn hmn ↦ ?_⟩
      obtain ⟨r, hr, hrs, hrG, h⟩ := hfs n hn
      have hrG := hgs.mp hrG
      refine (mem_or_subset (apply_mem_codomain hff hn)
        (apply_mem_codomain hgfun hn)).resolve_left fun hlt ↦ hno ⟨_, hrG, r, hr, hrs,
          .refl (hG.subset hrG), n, hn, hmn, _, apply_mem_codomain hff hn, _,
          apply_mem_codomain hgfun hn, h, pair_apply_omega hgfun hn, hlt⟩)
  have hpre {t} := prefix_iff (S := S) (hβ := hβ) (t := t) hk hkb
  refine ⟨u, hu, g, hg', fun m hm v hv hvk hvu ↦ ?_⟩
  obtain ⟨w, hwv, r, hr, hrs, hwr, h⟩ := hd m hm v
    ((csIter_le_iff_of_mem S hk hβ hkb (hpre.mpr ⟨hv, hvk⟩) (hG.subset hu)).mp hvu)
  have hw := hpre.mp hwv.mem_left
  exact ⟨w, hw.1, hw.2, lift_le hβ hkb hwv, r, hr, hrs, lift_le hβ hkb hwr, h⟩

/-- A condition of `N` can be extended in `N`, compatibly with a generic filter containing an
`N`-generic condition, to decide a value less than the value of `h`. -/
private theorem next_value (hkb : k ⊆ β) (hD : Table (P S hβ) p ZFSet.omega D)
    (hm : Model M.carrier θ N) (hωN : ZFSet.omega ⊆ N) (hcl : DropClosed N (P S hβ) β D)
    (hh : ZFSet.IsFunc ZFSet.omega ZFSet.omega h)
    (hdom : ∀ g ∈ N, g ∈ omegaFunsIn M.carrier → EventuallyLe g h)
    (hkN : k ∈ N) (hkβ : k ∈ β) (hsN : s ∈ N)
    (hs : (P S hβ).Le s p) (hG : IsGeneric (P S hk) G)
    (hg : restrict s k ∈ G) (hu : IsUnboundedIn (M.extend _ hG).carrier (omegaFunsIn M.carrier))
    (hqG : q ∈ G) (hq : IsNGenericIn M.carrier (P S hk) N q) (i : ℕ) :
    ∃ r ∈ N, (P S hβ).Le r s ∧ restrict r k ∈ G ∧ Below D h (zfNat i) r := by
  have hpre {t} := prefix_iff (S := S) (hβ := hβ) (t := t) hk hkb
  have hle {u v} (hu : u ∈ (P S hk).P) (hv : v ∈ (P S hk).P) :=
    csIter_le_iff_of_mem S hk hβ hkb hu hv
  have hF {R : ZFSet.{u} → Prop} (v) : v ∈ ZFSet.sep (fun v ↦ v = restrict v k ∧
      (R v ∨ ∀ u ∈ (P S hβ).P, u = restrict u k → (P S hβ).Le u v → ¬ R u)) (P S hβ).P ↔
      v ∈ (P S hk).P ∧ (R v ∨ ∀ u, (P S hk).Le u v → ¬ R u) := by
    rw [ZFSet.mem_sep, ← and_assoc, ← hpre]
    refine and_congr_right fun hv ↦ or_congr_right ⟨fun h u hu ↦ ?_, fun h u hu huk huv ↦ ?_⟩
    · have := hpre.mp hu.mem_left
      exact h u this.1 this.2 (lift_le hβ hkb hu)
    · exact h u ((hle (hpre.mpr ⟨hu, huk⟩) hv).mp huv)
  have hA := hcl.first [k, s] (.cons ⟨hkN, hkβ⟩ (.cons ⟨hsN, hs.mem_left⟩ .nil))
  obtain ⟨v, hvG, hvN, hv⟩ := meets_submodel hm.elem.1 (hm.trans hA) hA
    (hF (R := fun v ↦ ∃ g ∈ omegaFunsIn M.carrier, Surpass (P S hβ) D k s v g))
    (fun u v huv ⟨γ, hγ, h⟩ ↦ ⟨γ, hγ, fun x hx w hw hwk hwu ↦
      h x hx w hw hwk (hwu.trans (lift_le hβ hkb huv))⟩) hG hqG hq
    (exists_surpass hkb hD hs hG hg hu)
  have hvP := (hpre.mp (hG.subset hvG)).1
  obtain ⟨g, hgN, hg'⟩ := hm.pick (hcl.level [k, s, v] (.cons ⟨hkN, hkβ⟩
    (.cons ⟨hsN, hs.mem_left⟩ (.cons ⟨hvN, hvP⟩ .nil)))) (by
      obtain ⟨g, hg, h⟩ := hv
      exact ⟨g, ZFSet.mem_sep.mpr ⟨hg, h⟩⟩)
  obtain ⟨hgO, hgv⟩ := ZFSet.mem_sep.mp hg'
  replace hgv : Surpass (P S hβ) D k s v g := hgv
  obtain ⟨hgV, hgf⟩ := mem_omegaFunsIn.mp hgO
  -- Beyond `m` the function `h` is at least `g`.
  obtain ⟨m, hmω, him, hgh⟩ : ∃ m ∈ ZFSet.omega.{u}, zfNat i ⊆ m ∧
      ∀ n ∈ ZFSet.omega, m ⊆ n → apply g n ⊆ apply h n := by
    obtain ⟨m, hm, h⟩ := hdom g hgN hgO
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
    exact ⟨zfNat (max i m), zfNat_mem_omega _, zfNat_subset_iff.mpr (le_max_left i m),
      fun n hn hmn ↦ h n hn fun _ hz ↦ hmn (zfNat_subset_iff.mpr (le_max_right i m) hz)⟩
  have hmN := hωN hmω
  have hB := hcl.second [k, s, g, m] (.cons ⟨hkN, hkβ⟩ (.cons ⟨hsN, hs.mem_left⟩
    (.cons ⟨hgN, hgO⟩ (.cons ⟨hmN, hmω⟩ .nil))))
  obtain ⟨w, hwG, hwN, hw⟩ := meets_submodel hm.elem.1 (hm.trans hB) hB
    (hF (R := Drops (P S hβ) D k s g m))
    (fun u v huv ⟨r, hr, hrs, hvr, h⟩ ↦ ⟨r, hr, hrs, (lift_le hβ hkb huv).trans hvr, h⟩) hG hqG hq
    (by
      have hPm := (P S hβ).P_mem
      have hDm := hD.mem
      have hkV := csIter_mem_M S hk
      have hsV : s ∈ M.carrier := trans hPm hs.mem_left
      have hmV := hm.trans hmN
      have hled := definable_le (P S hβ)
      obtain ⟨w, hw, h, -⟩ := hG.meets_definable_denseBelow hvG (Q := Drops (P S hβ) D k s g m)
        (by unfold Drops Below; zfdef [hled]) (fun u hu huv ↦ by
          obtain ⟨w, hw, hwk, hwu, h⟩ := hgv m hmω u (hpre.mp hu).1 (hpre.mp hu).2
            (lift_le hβ hkb huv)
          have hw' := hpre.mpr ⟨hw, hwk⟩
          exact ⟨w, hw', (hle hw' hu).mp hwu, h⟩)
      exact ⟨w, hw, h⟩)
  obtain ⟨r, hrN, hr⟩ := hm.pick (hcl.witness [k, s, g, m, w] (.cons ⟨hkN, hkβ⟩
    (.cons ⟨hsN, hs.mem_left⟩ (.cons ⟨hgN, hgO⟩ (.cons ⟨hmN, hmω⟩
      (.cons ⟨hwN, (hpre.mp (hG.subset hwG)).1⟩ .nil)))))) (by
      obtain ⟨r, hr, h⟩ := hw
      exact ⟨r, ZFSet.mem_sep.mpr ⟨hr, h⟩⟩)
  obtain ⟨hrP, hrs, hwr, n, hn, hmn, x, hx, y, hy, hxD, hyg, hxy⟩ := ZFSet.mem_sep.mp hr
  have hrk := res_mem (S := S) (hβ := hβ) hk hrP
  refine ⟨r, hrN, hrs, hG.upward hwG hrk ((hle (hG.subset hwG) hrk).mp hwr),
    n, hn, fun _ hz ↦ hmn (him hz), x, hx, _, apply_mem_codomain hh hn, hxD,
    pair_apply_omega hh hn, hgh n hn hmn ?_⟩
  exact (apply_eq_of_mem (isFunction_of_isFunc hgf) hyg).symm ▸ hxy

/-- **Limit stages.** If the functions of the first model are unbounded at all earlier stages of a
countable support iteration of proper posets, then they are unbounded at a limit stage. -/
theorem unbounded_limit (hprop : CSIterAllProper M S) (hne : β ≠ ∅)
    (hlim : ∀ k ∈ β, insert k k ∈ β)
    (h : ∀ k ∈ β, ∀ (hk : k ∈ insert κ κ) K (hK : IsGeneric (P S hk) K),
      IsUnboundedIn (M.extend _ hK).carrier (omegaFunsIn M.carrier))
    (hG : IsGeneric (P S hβ) G) :
    IsUnboundedIn (M.extend _ hG).carrier (omegaFunsIn M.carrier) := by
  have hO := omegaFunsIn_mem (M := M.carrier)
  refine isUnboundedIn_of_exceeds hO (fun _ h ↦ h) (fun p hp D hD ↦ ?_) hG
  have hP := (P S hβ).P_mem
  have hDm := hD.mem
  have hpV : p ∈ M.carrier := trans hP hp
  have hle := definable_le (P S hβ)
  obtain ⟨C, hC, hcl⟩ := exists_dropCode (Q := P S hβ) (csIter_mem_M S hβ) hDm
  obtain ⟨θ, N, hm, hN⟩ := exists_model (V := M.carrier) (xs := [(P S hβ).P, (P S hβ).le, p,
    TransitiveModel.powersetIn M.carrier (P S hβ).P, C]) (by
      simp [hP, hC, hpV, (P S hβ).le_mem, powersetIn_mem hP])
  have hpN := hN p (by simp)
  obtain ⟨w, H⟩ := LabelFusion.Route.exists_route hprop hne hlim hm
    (hm.elem.2.2.1 (hN _ (by simp))) (hN (P S hβ).P (by simp)) (hN (P S hβ).le (by simp))
  replace hcl := hcl θ N hm (hN C (by simp))
  have hNV := hm.elem.1
  have hωN : ZFSet.omega ⊆ N :=
    elemSubmodel_omega_subset hm.mem hm.regular hm.omega hm.elem.2.2 ⟨_, hpN⟩
  -- The function `h` dominates all functions of the submodel.
  obtain ⟨g, hg, hdom⟩ := exists_dominating (V := M.carrier) (C := N ∩ omegaFunsIn M.carrier)
    (inter_mem hNV hO) (hasInjectionIn_trans (inter_mem hNV hO) hNV omega_mem
      (hasInjectionIn_of_subset (inter_mem hNV hO) fun _ h ↦ (ZFSet.mem_inter.mp h).1)
      hm.elem.2.1) fun _ h ↦ (ZFSet.mem_inter.mp h).2
  obtain ⟨hgV, hgf⟩ := mem_omegaFunsIn.mp hg
  let J (i s : ZFSet.{u}) := (P S hβ).Le s p ∧ ∀ n ∈ i, Below D g n s
  have hJ : Definable2 M.carrier J := by unfold J Below; zfdef [hle]
  obtain ⟨q, hqp, hq⟩ := LabelFusion.exists_fusion H hJ (fun i K hK q hqK hq s hsN hsP hsK hJs ↦ by
    obtain ⟨hsp, hold⟩ := hJs
    obtain ⟨r, hrN, hrs, hrK, hr⟩ := next_value (H.sub i) hD hm hωN hcl hgf
      (fun f hf hfO ↦ hdom f (ZFSet.mem_inter.mpr ⟨hf, hfO⟩)) (H.info i).1
      (H.info i).2 hsN hsp hK hsK (h _ (H.info i).2 _ K hK) hqK hq i
    refine ⟨r, hrN, hrs, hrK, hrs.trans hsp, fun n hn ↦ ?_⟩
    rcases ZFSet.mem_insert_iff.mp hn with rfl | hn
    · exact hr
    · obtain ⟨j, hj, hnj, x, hx, y, hy, hxD, h⟩ := hold n hn
      exact ⟨j, hj, hnj, x, hx, y, hy, hD.down _ _ _ _ hxD hrs, h⟩) hp hpN
    ⟨.refl hp, fun n hn ↦ (ZFSet.notMem_empty n hn).elim⟩
  refine ⟨g, hg, q, hqp, fun m hm s _ hs ↦ ?_⟩
  obtain ⟨i, rfl⟩ := mem_omega_iff.mp hm
  obtain ⟨u, hus, r, -, hur, hJr⟩ := hq (i+1) s hs
  obtain ⟨n, hn, hin, x, hx, y, hy, hxD, h⟩ := hJr.2 _ (ZFSet.mem_insert (zfNat i) (zfNat i))
  exact ⟨u, hus.mem_left, hus, n, hn, hin, x, hx, y, hy, hD.down _ _ _ _ hxD hur, h⟩

end Limit

/-! ### The iteration -/

/-- The functions of a model are unbounded in the model. -/
theorem isUnboundedIn_omegaFunsIn {V : Set ZFSet.{u}} [TransitiveModel V] :
    IsUnboundedIn V (omegaFunsIn V) := by
  refine ⟨fun _ h ↦ h, fun g hg ↦ ?_⟩
  obtain ⟨hgV, hgf⟩ := mem_omegaFunsIn.mp hg
  have hω : ZFSet.omega.{u} ∈ V := omega_mem
  obtain ⟨f, hf, hff, hfs⟩ := exists_selector_of_definable (M := V) hω hω
    (P := fun n y ↦ ∃ x ∈ ZFSet.omega.{u}, ZFSet.pair n x ∈ g ∧ x ∈ y) (by zfdef) fun n hn ↦
      ⟨_, ZFSet.omega_succ (apply_mem_codomain hgf hn), _, apply_mem_codomain hgf hn,
        pair_apply_omega hgf hn, ZFSet.mem_insert _ _⟩
  refine ⟨f, mem_omegaFunsIn.mpr ⟨hf, hff⟩, fun ⟨m, hm, h⟩ ↦ ?_⟩
  obtain ⟨x, -, hx, hxf⟩ := hfs m hm
  have := h m hm (fun _ h ↦ h) hxf
  rw [apply_eq_of_mem (isFunction_of_isFunc hgf) hx] at this
  exact ZFSet.mem_irrefl x this

private theorem isUnboundedIn_congr {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
    {F : ZFSet.{u}} (h : W = V) (hF : IsUnboundedIn V F) : IsUnboundedIn W F := by
  subst h
  exact ⟨fun f hf ↦ mem_omegaFunsIn.mpr (mem_omegaFunsIn.mp (hF.1 hf)),
    fun g hg ↦ hF.2 g (mem_omegaFunsIn.mpr (mem_omegaFunsIn.mp hg))⟩

variable {M : CTM.{u}} {κ : ZFSet.{u}} {S : CSIterSpec M κ}

/-- **The ground reals stay unbounded.** The functions of the first model are unbounded at all
stages of a countable support iteration of proper almost bounding posets. -/
theorem unbounded_iteration (hprop : CSIterAllProper M S)
    (hS : ∀ γ (hγ : γ ∈ κ) K (hK : IsGeneric (P S (ZFSet.mem_insert_of_mem κ hγ)) K),
      AlmostBounding (M.extend _ hK).carrier ((csIterStageQ M S hγ).eval hK)) :
    ∀ β (hβ : β ∈ insert κ κ) G (hG : IsGeneric (P S hβ) G),
      IsUnboundedIn (M.extend _ hG).carrier (omegaFunsIn M.carrier) := by
  refine stage_induction (fun h G hG ↦ ?_) (fun γ hγ h ih J hJ ↦ ?_)
    (fun β hβ hne hl ih G hG ↦ unbounded_limit hprop hne hl
      (fun k hk hk' ↦ ih k hk hk') hG) S
  · exact isUnboundedIn_congr (ProperPreservation.extend_zero h hG) isUnboundedIn_omegaFunsIn
  · obtain ⟨K, hK, H, hH, he⟩ := exists_split hγ h hJ
    exact isUnboundedIn_congr he ((hS γ hγ K hK).isUnboundedIn
      (subset_genericExtension _ hK.one_mem omegaFunsIn_mem) (ih K hK) hH)

/-- Under CH there are at most `ℵ₁` functions on the natural numbers. -/
private theorem hasInjectionIn_omegaFunsIn {V : Set ZFSet.{u}} [TransitiveModel V]
    (hCH : CHIn V) : HasInjectionIn V (omegaFunsIn V) (aleph1In V) :=
  hasInjectionIn_trans omegaFunsIn_mem (powersetIn_mem omega_mem) aleph1In_mem
    rnd_hasInjectionIn_omegaFunsIn_powerset hCH

private theorem boundingNumber_of_unbounded {V W : Set ZFSet.{u}} [TransitiveModel V]
    [TransitiveModel W] (hVW : V ⊆ W) (h1 : aleph1In W = aleph1In V) (hCH : CHIn V)
    (hu : IsUnboundedIn W (omegaFunsIn V)) : BoundingNumberEqAleph1In W := by
  obtain ⟨e, he, hinj⟩ := hasInjectionIn_omegaFunsIn hCH
  exact ⟨_, hVW omegaFunsIn_mem, ⟨e, hVW he, h1.symm ▸ hinj⟩, hu⟩

/-- Over a model of CH, a countable support iteration of proper almost bounding posets gives a model
of `𝔟 = ℵ₁`. -/
theorem boundingNumberEqAleph1In_iteration (hCH : CHIn M.carrier) (hprop : CSIterAllProper M S)
    (hS : ∀ γ (hγ : γ ∈ κ) K (hK : IsGeneric (P S (ZFSet.mem_insert_of_mem κ hγ)) K),
      AlmostBounding (M.extend _ hK).carrier ((csIterStageQ M S hγ).eval hK))
    {β : ZFSet.{u}} (hβ : β ∈ insert κ κ) {G : Set ZFSet.{u}} (hG : IsGeneric (P S hβ) G) :
    BoundingNumberEqAleph1In (M.extend _ hG).carrier :=
  boundingNumber_of_unbounded (subset_genericExtension _ hG.one_mem) (proper_preserves_aleph1 M _
    (csIter_isProper_of_shelahIH S hβ (csIter_shelah_extension S hprop hβ)) hG) hCH
    (unbounded_iteration hprop hS β hβ G hG)

end TopologyByExample.Forcing.FiniteNorm
