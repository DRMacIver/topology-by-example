/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Vertices.Mixed
public import TopologyByExample.Forcing.Capture.Frame.Vertices.Localize
import TopologyByExample.Forcing.Internal.HTheta

/-!
# Keeping countably many families predense

The mixed tuples to treat are indexed by a sealed family, a tuple of old coordinates
and a finite assignment of the remaining coordinates. Number these requests. At each
level handle all requests numbered below that level, so each is handled at arbitrarily
large levels.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureVertices

open TransitiveModel PartitionForcing

variable {V : Set ZFSet.{u}} [TransitiveModel V] {J K E I l m n D p q a : ZFSet.{u}}

/-- Finite sequences in a countable set are countable. -/
theorem countable_seqs (hi : I ∈ V) (hc : IsCountableIn V I) :
    IsCountableIn V (finSeqs I) :=
  hasInjectionIn_trans (finSeqs_mem_of_mem hi) (finSeqs_mem_of_mem omega_mem) omega_mem
    (hasInjectionIn_finSeqs_map hi omega_mem hc) isCountableIn_finSeqs_omega

/-- Finitely many requests have a number below a given natural number. -/
theorem early_finite (he : IsInjection I ZFSet.omega E) (hn : n ∈ ZFSet.omega) :
    {x | x ∈ I ∧ apply E x ∈ n}.Finite := by
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp hn
  have hf : {x | x ∈ zfNat.{u} k}.Finite :=
    Set.encard_ne_top_iff.mp (size_ne_top_of_le (size_zfNat _).le)
  refine hf.of_injOn (f := apply E) (fun _ h ↦ h.2) ?_
  intro x hx y hy hxy
  exact he.2 x hx.1 y hy.1 _ (apply_mem_codomain he.1 hx.1)
    (graph he.1 hx.1) (hxy.symm ▸ graph he.1 hy.1)

/-- The sealed families, each labelled by its arity. -/
def Seals (V : Set ZFSet.{u}) (J K : ZFSet.{u}) : Prop :=
  ∀ z ∈ K, ∃ m ∈ ZFSet.omega.{u}, ∃ D ∈ V, z = ZFSet.pair m D ∧ Predense J m D

/-- The family of seals is definable. -/
theorem definable_seals : Definable2 V (Seals V) := by
  have h : Definable2 V fun J K ↦ ∀ z ∈ K, ∃ m ∈ ZFSet.omega.{u}, ∃ D ∈ V,
      z = ZFSet.pair m D ∧ (m ∈ ZFSet.omega ∧ Predense J m D) := by
    zfdef [definable_predense]
  refine h.of_iff fun _ _ ↦ ⟨fun h z hz ↦ ?_, fun h z hz ↦ ?_⟩
  · obtain ⟨m, hm, D, hd, he, -, hp⟩ := h z hz
    exact ⟨m, hm, D, hd, he, hp⟩
  obtain ⟨m, hm, D, hd, he, hp⟩ := h z hz
  exact ⟨m, hm, D, hd, he, hm, hp⟩

omit [TransitiveModel V] in
/-- Unpack a labelled seal. -/
theorem Seals.get (h : Seals V J K) (hd : ZFSet.pair m D ∈ K) :
    m ∈ ZFSet.omega ∧ D ∈ V ∧ Predense J m D := by
  obtain ⟨m', hm, D', hd, he, h⟩ := h _ hd
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
  exact ⟨hm, hd, h⟩

/-- The set of requests for mixed tuples. -/
def requests (J K : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.prod K (ZFSet.prod (finSeqs J) (finSeqs ZFSet.omega))

/-- The mixed requests are in the model. -/
theorem requests_mem (hj : J ∈ V) (hk : K ∈ V) : requests J K ∈ V :=
  prod_mem hk (prod_mem (finSeqs_mem_of_mem hj) (finSeqs_mem_of_mem omega_mem))

/-- The mixed requests form a countable set. -/
theorem requests_countable (hj : J ∈ V) (hk : K ∈ V)
    (hcj : IsCountableIn V J) (hck : IsCountableIn V K) : IsCountableIn V (requests J K) :=
  isCountableIn_prod hk (prod_mem (finSeqs_mem_of_mem hj) (finSeqs_mem_of_mem omega_mem)) hck
    (isCountableIn_prod (finSeqs_mem_of_mem hj) (finSeqs_mem_of_mem omega_mem)
      (countable_seqs hj hcj) isCountableIn_finSeqs_omega)

/-- The task attached to a coded request at a single level. -/
def Task (V : Set ZFSet.{u}) [TransitiveModel V] (J l z n p : ZFSet.{u}) : Prop :=
  ∀ m ∈ ZFSet.omega.{u}, ∀ D ∈ V, ∀ q ∈ V, ∀ a ∈ V,
    z = ZFSet.pair (ZFSet.pair m D) (ZFSet.pair q a) → ZFSet.IsFunc m J q →
    Handles V J l m D q a n p

/-- Tasks are definable in the old model. -/
theorem definable_task (hj : J ∈ V) (hl : l ∈ V) : Definable3 V (Task V J l) := by
  have hv := sacksP_mem (M := V)
  unfold Task Handles Fits Serves
  zfdef [def_app, app_mem, definable_apart, definable_cuts, definable_common]

/-- Completing a task is preserved by refinement. -/
theorem Task.below {z : ZFSet.{u}} (h : Task V J l z n p) (hle : Below l q p) :
    Task V J l z n q :=
  fun _ hm _ hd _ hq _ ha he hf ↦ (h _ hm _ hd _ hq _ ha he hf).below hle

private theorem task_step (hJ : Forest V J) (hs : Seals V J K) (hl : l ∈ ZFSet.omega)
    (hn : n ∈ ZFSet.omega) {z : ZFSet.{u}} (hz : z ∈ requests J K)
    (hp : ZFSet.IsFunc l J p) :
    ∃ r, ZFSet.IsFunc l J r ∧ Keep V l n r p ∧ Task V J l z n r := by
  obtain ⟨w, hw, z', hz', rfl⟩ := ZFSet.mem_prod.mp hz
  obtain ⟨m, hm, D, -, rfl, hd⟩ := hs _ hw
  obtain ⟨q, -, a, -, rfl⟩ := ZFSet.mem_prod.mp hz'
  suffices ∃ r, ZFSet.IsFunc l J r ∧ Keep V l n r p ∧
      (ZFSet.IsFunc m J q → Handles V J l m D q a n r) by
    obtain ⟨r, hr, hk, h⟩ := this
    refine ⟨r, hr, hk, fun m' _ D' _ q' _ a' _ he ↦ ?_⟩
    obtain ⟨h₁, h₂⟩ := ZFSet.pair_inj.mp he
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h₁
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h₂
    exact h
  by_cases hq : ZFSet.IsFunc m J q
  · obtain ⟨k, rfl⟩ := mem_omega_iff.mp hn
    obtain ⟨r, hr, hk, h⟩ := hd.handle hJ hl hm hq a hp k
    exact ⟨r, hr, hk, fun _ ↦ h⟩
  exact ⟨p, hp, fun _ hi ↦ .refl (hJ.tree (apply_mem_codomain hp hi)), fun h ↦ (hq h).elim⟩

private theorem tasks_finite (hJ : Forest V J) (hs : Seals V J K) (hl : l ∈ ZFSet.omega)
    (hn : n ∈ ZFSet.omega) {H : Set ZFSet.{u}} (hf : H.Finite) (hh : ∀ z ∈ H, z ∈ requests J K)
    (hp : ZFSet.IsFunc l J p) :
    ∃ r, ZFSet.IsFunc l J r ∧ Keep V l n r p ∧ ∀ z ∈ H, Task V J l z n r := by
  induction H, hf using Set.Finite.induction_on with
  | empty =>
    exact ⟨p, hp, fun _ hi ↦ .refl (hJ.tree (apply_mem_codomain hp hi)), fun _ h ↦ h.elim⟩
  | @insert z H _ _ ih =>
    obtain ⟨q, hq, hqp, h⟩ := ih fun x hx ↦ hh x (Set.mem_insert_of_mem _ hx)
    obtain ⟨r, hr, hrq, h'⟩ := task_step hJ hs hl hn (hh z (Set.mem_insert _ _)) hq
    refine ⟨r, hr, hrq.trans hqp, fun x hx ↦ ?_⟩
    rcases hx with rfl | hx
    · exact h'
    exact (h x hx).below hrq.below

/-- Every sealed set is handled at every finite level. -/
def Protected (V : Set ZFSet.{u}) [TransitiveModel V] (J K l p : ZFSet.{u}) : Prop :=
  ∀ m D, ZFSet.pair m D ∈ K → ∀ q, ZFSet.IsFunc m J q →
    ∀ a ∈ finSeqs ZFSet.omega.{u}, ∀ n ∈ ZFSet.omega.{u}, Handles V J l m D q a n p

/-- Preserving every sealed family can be imposed as a single fusion requirement. -/
theorem preservation_demand (hJ : Forest V J) (hc : IsCountableIn V J)
    (hk : K ∈ V) (hck : IsCountableIn V K) (hs : Seals V J K) (hl : l ∈ ZFSet.omega) :
    ∃ R, Demand V J l R ∧ ∀ p, (∀ n ∈ ZFSet.omega.{u}, R n p) → Protected V J K l p := by
  obtain ⟨E, he, hei⟩ := requests_countable hJ.mem hk hc hck
  let R (n p : ZFSet.{u}) := ∀ z ∈ requests J K, apply E z ∈ n → Task V J l z n p
  have hv := requests_mem hJ.mem hk
  have ht := definable_task hJ.mem (trans omega_mem hl)
  have hd : Definable2 V R := by
    unfold R
    zfdef [ht, def_app, app_mem]
  refine ⟨R, ⟨hd, fun _ _ _ _ _ h a z hz he ↦ (a z hz he).below h, ?_⟩, ?_⟩
  · intro n hn p hp
    obtain ⟨r, hr, hk, h⟩ := tasks_finite hJ hs hl hn (early_finite hei hn) (fun _ h ↦ h.1) hp
    exact ⟨r, hr, hk, fun _ hz he ↦ h _ ⟨hz, he⟩⟩
  · intro p h m D hd q hq a ha n hn
    obtain ⟨hm, hdv, -⟩ := hs.get hd
    let z := ZFSet.pair (ZFSet.pair m D) (ZFSet.pair q a)
    have hz : z ∈ requests J K := ZFSet.pair_mem_prod.mpr ⟨hd,
      ZFSet.pair_mem_prod.mpr ⟨mem_finSeqs.mpr ⟨m, hm, hq⟩, ha⟩⟩
    have hw := apply_mem_codomain hei.1 hz
    have hb := union_mem_of_isOrdinal isOrdinal_omega hn (ZFSet.omega_succ hw)
    have h' := h _ hb z hz (ZFSet.mem_union.mpr (.inr (ZFSet.mem_insert _ _)))
    exact (h' _ hm _ hdv _ (func_mem hm hJ.mem hq) _
      (trans (finSeqs_mem_of_mem omega_mem) ha) rfl hq).earlier
      (fun _ h ↦ ZFSet.mem_union.mpr (.inl h))

end TopologyByExample.Forcing.CaptureVertices
