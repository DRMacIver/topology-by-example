/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.Marks.Realize
public import TopologyByExample.Forcing.Capture.Mixed.Masters.Tasks

/-!
# Single-model masters

Fusion meets the ordinary dense sets and gives predensity for all
pattern conditions at once. It preserves any prescribed finite family
of paths in the trees of the model.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureMarks

open TransitiveModel PPointLimit TreePoset CaptureEvents

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W] {P : ForcingPoset V}
  {A B C D E F H I J K L R S T U X Y Z : ZFSet.{u}}
  {a b c d e f g i j k l m n p q r s t u v w x y z α β γ δ η θ ξ : ZFSet.{u}}
  {G : Set ZFSet.{u}}

variable {Q : ZFSet.{u}} {R₀ : ForcingPoset V}

/-- A master for a model, also generic on the product with every pattern. -/
structure Master (R P : ForcingPoset V) (K p : ZFSet.{u}) : Prop where
  basic : IsNGenericIn V R K p
  product : ∀ w ∈ P.P, IsNGenericIn V (prodPoset R P) K (ZFSet.pair p w)

/-- Genericity passes to a stronger condition. -/
theorem generic_mono (h : IsNGenericIn V P K p) (hle : P.Le q p) : IsNGenericIn V P K q :=
  ⟨hle.mem_left, fun _ hd hs hh r hr ↦ h.2 _ hd hs hh r (hr.trans hle)⟩

/-- Being a product master passes to a stronger condition. -/
theorem Master.mono (h : Master R₀ P K p) (hle : R₀.Le q p) : Master R₀ P K q :=
  ⟨generic_mono h.basic hle, fun _ hw ↦ generic_mono (h.product _ hw)
    (prodPoset_le_iff.mpr ⟨hle, P.le_refl _ hw⟩)⟩

/-- A single-model series with product predensity and a union condition. -/
structure Single (P : ForcingPoset V) (ha : A ∈ V) (K p B Q : ZFSet.{u}) : Prop
    extends Realized P A (Model.height V K) Q where
  start : p ∈ Q
  model : Q ⊆ K
  clear_all : ∀ q ∈ Q, Clear q B
  full : Full (poset P ha) K {x | x ∈ Q}
  product : ProductTrace (poset P ha) P K Q

/-- The union of the series is a master. -/
theorem Single.master {ha : A ∈ V} (h : Single P ha K p B Q) (hk : Model V θ K) :
    Master (poset P ha) P K (limit P A Q) :=
  ⟨generic_of_full h.full (h.valid ha) fun _ hq ↦ h.below hq,
    fun _ hw ↦ h.product.generic hk h.model (h.valid ha) (fun _ hq ↦ h.below hq) hw⟩

/-- A packed condition is clear of the empty set of protections. -/
theorem clear_empty (hp : p ∈ conditions P A) : Clear p ∅ := by
  obtain ⟨a, F, rfl⟩ := unpack hp
  exact clear_pack.mpr fun d hd ↦ (ZFSet.notMem_empty d hd).elim

/-- The empty set of paths always qualifies. -/
theorem paths_empty : Paths V A K δ ∅ :=
  ⟨by simp, fun _ h ↦ (ZFSet.notMem_empty _ h).elim,
    fun _ _ h ↦ (ZFSet.notMem_empty _ h).elim, fun _ _ h ↦ (ZFSet.notMem_empty _ h).elim⟩

variable {M : CTM.{u}} {P : ForcingPoset M.carrier}

/-- A series providing total and product genericity while avoiding the given paths. -/
theorem Sound.single (h : Sound P A) (hf : Quiet P) (hk : Model M.carrier θ K)
    (hp : p ∈ conditions P A) (hpk : p ∈ K)
    (hb : Paths M.carrier A K (Model.height M.carrier K) B) (hbv : B ∈ M.carrier)
    (hc : Clear p B) : ∃ Q, Single P h.mem K p B Q := by
  have hpar := parameters hk hp hpk
  have hpool := pool P h.mem hk
  have hx := union_mem hbv (canopy_mem h.mem hk.elem.1 hk.height_mem)
  obtain ⟨D, hd, hD⟩ := product_schedule h hf hk hpar hx fun _ hh ↦
    hb.canopy hk.height_mem hh h.mem hk.elem.1 hbv
  have hB := (mem_finSubsetsIn_iff hx).mpr
    (show B ⊆ _ ∧ Set.Finite {x | x ∈ B} from
      ⟨fun _ h ↦ ZFSet.mem_union.mpr (.inl h), hb.finite⟩)
  obtain ⟨Q, hQ, hh⟩ := hpool.fuse h hf hx (fun _ h ↦ ZFSet.mem_union.mpr (.inr h))
    (ZFSet.mem_inter.mpr ⟨hp, hpk⟩) hB hc hd
  have hs : Q ⊆ K := fun _ hq ↦ (ZFSet.mem_inter.mp (hQ.sub hq)).2
  exact ⟨_, hh, hQ.start, hs, hQ.protects, (hD hQ).full hk hpar.order hs, hD hQ⟩

/-- A master which avoids all prescribed paths. -/
theorem Sound.master (h : Sound P A) (hf : Quiet P) (hk : Model M.carrier θ K)
    (hp : p ∈ conditions P A) (hpk : p ∈ K)
    (hb : Paths M.carrier A K (Model.height M.carrier K) B) (hbv : B ∈ M.carrier)
    (hc : Clear p B) :
    ∃ q, (poset P h.mem).Le q p ∧ Master (poset P h.mem) P K q ∧
      Short q (Model.height M.carrier K) ∧ Clear q B := by
  obtain ⟨Q, hh⟩ := h.single hf hk hp hpk hb hbv hc
  exact ⟨_, hh.below hh.start, hh.master hk, hh.short, hh.clear hh.clear_all⟩

/-- The simultaneous marking order is proper. -/
theorem Sound.proper (h : Sound P A) (hf : Quiet P) :
    IsProperIn M.carrier (poset P h.mem) := by
  intro θ hθ hr h₁ _ K hk _ _ p hp hpk
  have hk' : Model M.carrier θ K := ⟨hθ, hr, h₁, hk⟩
  obtain ⟨q, hq, hh, -⟩ := h.master hf hk' hp hpk paths_empty (empty_mem _) (clear_empty hp)
  exact ⟨_, hq.mem_left, hq, hh.basic⟩

end TopologyByExample.Forcing.CaptureMarks
