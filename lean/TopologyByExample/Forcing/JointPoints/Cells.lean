/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.JointPoints.Requests
public import TopologyByExample.Forcing.JointPoints.Dense

/-!
# Targets for new entries

Within the elementary submodel we keep an open set on finitely many
coordinates and a small open exceptional set. The remaining tuples in the
submodel must belong to the target. A centre witnesses this requirement
even after a prescribed enlargement of the exceptional set. Retaining
centres for every request allows us to meet a dense set while putting all
new entries at centres for a previously chosen request.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CompactPoints.Joint

open TransitiveModel TreePoset PPointLimit PartitionTight ProperIteration FarRelationRows

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {I J K θ v T B r s x F W C f G p D : ZFSet.{u}}

/-- A cell with centre `x` realising a request `r` within a target `T`. -/
structure Cell (V : Set ZFSet.{u}) [TransitiveModel V] (I J K T r v F W x : ZFSet.{u}) : Prop where
  /-- The coordinates of the cell. -/
  finite : v ∈ finSubsetsIn V I
  /-- The coordinates belong to the submodel. -/
  coords : v ∈ K
  /-- The requested coordinates are included. -/
  extendsSupport : fst r ⊆ v
  /-- The exceptional set is small. -/
  small : F ∈ J
  /-- The exceptional set is open. -/
  exc : F ∈ opens V I v
  /-- The exceptional set belongs to the submodel. -/
  exception : F ∈ K
  /-- The patch is open. -/
  patch : W ∈ opens V I v
  /-- The patch belongs to the submodel. -/
  region : W ∈ K
  /-- The target contains the difference of the two sets in the submodel. -/
  target : ∀ z ∈ K, z ∈ W → z ∉ F → z ∈ T
  /-- The centre belongs to the submodel. -/
  centre : x ∈ K
  /-- The centre belongs to the patch. -/
  inside : x ∈ W
  /-- The centre avoids even the enlarged exceptional set. -/
  outside : x ∉ value (snd r) v F

/-- The set of all possible centres. -/
def centres (V : Set ZFSet.{u}) [TransitiveModel V] (I J K T r : ZFSet.{u}) :=
  ZFSet.sep (fun x ↦ ∃ v ∈ K, ∃ F ∈ K, ∃ W ∈ K, v ∈ finSubsetsIn V I ∧ fst r ⊆ v ∧
    F ∈ J ∧ F ∈ opens V I v ∧ W ∈ opens V I v ∧ (∀ z ∈ K, z ∈ W → z ∉ F → z ∈ T) ∧
      x ∈ W ∧ x ∉ value (snd r) v F) K

theorem mem_centres : x ∈ centres V I J K T r ↔ ∃ v F W, Cell V I J K T r v F W x := by
  rw [centres, ZFSet.mem_sep]
  constructor
  · rintro ⟨hx, v, hvk, F, hfk, W, hwk, hv, hs, hj, ho, hw, ht, h, h'⟩
    exact ⟨v, F, W, hv, hvk, hs, hj, ho, hfk, hw, hwk, ht, hx, h, h'⟩
  · rintro ⟨v, F, W, h⟩
    exact ⟨h.centre, v, h.coords, F, h.exception, W, h.region, h.finite, h.extendsSupport,
      h.small, h.exc, h.patch, h.target, h.inside, h.outside⟩

theorem def_centres (hI : I ∈ V) (hj : J ∈ V) (hk : K ∈ V) :
    Definable3 V fun T r x ↦ x ∈ centres V I J K T r := by
  simp only [centres, ZFSet.mem_sep, value]
  have ho := definable_opens hI
  exact .and (.mem' (.var 2) (.const hk))
    (.bex' (.const hk) (.bex' (.const hk) (.bex' (.const hk)
    (.and (.mem' (.var 2) (.const (finSubsetsIn_mem hI))) (.and
      (.subset' (defTerm_fst (.var 4)) (.var 2)) (.and (.mem' (.var 1) (.const hj))
      (.and (ho.app (.var 2) (.var 1)) (.and (ho.app (.var 2) (.var 0))
        (.and (by zfdef) (.and (.mem' (.var 5) (.var 0))
          (.not (.mem' (.var 5) (.apply (defTerm_snd (.var 4))
            (.pair (.var 2) (.var 1)))))))))))))))

theorem centres_mono (hb : B ⊆ T) (hs : Above V I J s r) :
    centres V I J K B s ⊆ centres V I J K T r := by
  intro x hx
  obtain ⟨v, F, W, c⟩ := mem_centres.mp hx
  exact mem_centres.mpr ⟨v, F, W, c.finite, c.coords, fun _ h ↦ c.extendsSupport (hs.1 h),
    c.small, c.exc, c.exception, c.patch, c.region, fun _ h h' h'' ↦ hb (c.target _ h h' h''),
    c.centre, c.inside, fun h ↦ c.outside (hs.2 _ c.finite _ c.small c.exc h)⟩

theorem centre_mem (hr : Request V I J K r) (hx : x ∈ centres V I J K T r) : x ∈ T := by
  obtain ⟨v, F, W, c⟩ := mem_centres.mp hx
  exact c.target _ c.centre c.inside fun h ↦
    c.outside ((hr.func.grows c.finite c.small c.exc).2 h)

/-- A usable target admits a cell for each request in the submodel. -/
def Usable (V : Set ZFSet.{u}) [TransitiveModel V] (I J K T : ZFSet.{u}) :=
  ∀ r, Request V I J K r → ∃ x, x ∈ centres V I J K T r

theorem Context.def_usable (M : Context V I J θ K) : Definable1 V (Usable V I J K) := by
  have he (T : ZFSet.{u}) : Usable V I J K T ↔
      ∀ r ∈ requests V I J K, ∃ x ∈ K, x ∈ centres V I J K T r := by
    simp only [Usable, M.mem_requests]
    exact ⟨fun h r hr ↦ (h r hr).elim fun x hx ↦ ⟨x, ZFSet.sep_subset hx, hx⟩,
      fun h r hr ↦ (h r hr).elim fun x hx ↦ ⟨x, hx.2⟩⟩
  have h := def_centres (M.trans M.indices) (M.trans M.ideal) M.elem.1
  have hd := M.requests_mem
  have hk := M.elem.1
  change Definable1 V fun T ↦ Usable V I J K T
  simp only [he]
  zfdef [h]

theorem Context.initial_usable (M : Context V I J θ K) (H : Ideal V I J) :
    Usable V I J K K := by
  intro r hr
  have hg := hr.func.at_model M hr.graph hr.finite hr.support H.empty M.empty
  obtain ⟨x, hx, h, h'⟩ := witness M.toModel M.points (R := fun x ↦ x ∉ value (snd r) (fst r) ∅)
    (by have hne := M.nonempty; bdef hne)
    (H.avoid_one (hr.func.small H.mem H.memJ hr.finite H.empty))
  exact ⟨x, mem_centres.mpr ⟨_, _, _, hr.finite, hr.support, fun _ h ↦ h, H.empty,
    opens_empty H.mem, M.empty, opens_all H.mem, M.points, fun _ h _ _ ↦ h, hx, h, h'⟩⟩

theorem orbit_next (H : Ideal V I J) (hf : Enlarges V I J f)
    (h : Orbit V I f v F G C) {U : ZFSet.{u}} (hu : U ∈ C) : value f v U ∈ C := by
  obtain ⟨W, hw, hp⟩ := (h.2.1 U hu).2
  unfold value
  exact apply_eq_of_mem (isFunction_of_isFunc (hf.func H.mem H.memJ)) hp ▸ hw

theorem Context.meet_dense (M : Context V I J θ K) (H : Ideal V I J)
    (ht : Usable V I J K T) (hr : Request V I J K r)
    (hp : Cond V I J p) (hpk : p ∈ K) (hd : H.poset.IsDense D) (hdk : D ∈ K) :
    ∃ q ∈ K, q ∈ D ∧ H.poset.Le q p ∧
      ∀ α ∈ len q, α ∉ len p → apply (seq q) α ∈ centres V I J K T r := by
  obtain ⟨d, hdk, hd, hd'⟩ := M.dense_map H hp hpk hd hdk
  obtain ⟨f, hfk, hf, hfr, hfd⟩ := M.upper_map H hr.func hr.graph hd hdk
  obtain ⟨g, hgk, hg, hg'⟩ := M.close_map H hf hfk
  obtain ⟨x, hx⟩ := ht _ (request_pair hr.finite hr.support hg hgk)
  obtain ⟨v, F, W, c⟩ := mem_centres.mp hx
  obtain ⟨C, -, -, hc⟩ := hg' v c.finite c.coords F c.small c.exc c.exception
  have hs := hf.small H.mem H.memJ c.finite c.small
  have ho := (hf.grows c.finite c.small c.exc).1
  have hk := hf.at_model M hfk c.finite c.coords c.small c.exception
  have hn : x ∉ value d v (value f v F) := by
    intro h
    apply c.outside
    rw [snd_pair, hc.2.2.2]
    exact ZFSet.mem_sUnion.mpr ⟨_, orbit_next H hf hc (orbit_next H hf hc hc.1),
      hfd v c.finite _ hs ho h⟩
  obtain ⟨q, hqk, hq, hqp, hq'⟩ := hd' v c.finite _ hs ho hk W c.patch c.region x c.inside hn
  refine ⟨q, hqk, hq, hqp, fun α hα hn ↦ ?_⟩
  obtain ⟨h, h'⟩ := hq' α hα hn
  refine mem_centres.mpr ⟨v, F, W, c.finite, c.coords, ?_, c.small, c.exc, c.exception,
    c.patch, c.region, c.target, M.point (H.le_iff.mp hqp).1 hqk hα, h,
    fun h ↦ h' (hfr _ c.finite _ c.small c.exc h)⟩
  simpa only [fst_pair] using c.extendsSupport

end TopologyByExample.Forcing.CompactPoints.Joint
