/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.Context.Relations
public import TopologyByExample.Forcing.Capture.Mixed.Transfer.Commute
public import TopologyByExample.Forcing.Capture.Mixed.Transfer.Hits

/-!
# Reflecting a choice in the commuted extension

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureMixed

open TransitiveModel PPointLimit TreePoset CaptureFormula CaptureIteration

open CaptureCanonical CaptureCuts CaptureThreads CaptureStages

variable {V : Set ZFSet.{u}} [TransitiveModel V] {W : Set ZFSet.{u}} [TransitiveModel W]
  {M : CTM.{u}}
  {P : ForcingPoset V} {Q : ForcingPoset V} {Φ : Recipe.{u}} {G J H' : Set ZFSet.{u}}
  {A B C D E F H I K L N S T X Y Z a b c d e f i j k l m n p q r t u v w x y z
    α β γ δ κ θ σ τ : ZFSet.{u}}

/-- After the vertical step, the horizontal quotient is ccc. If the
vertical filter meets the represented set, a condition witnessing this
can be found in the model lifted through the vertical step. -/
theorem Represents.reflect (h : Represents I D A E F H)
    (hk : Model V θ K) (hc : HasCCC V P) (hg : IsGeneric P G)
    (hh : ∀ x, x ∈ H ↔ x ∈ G) (hp : P.P ∈ K) (hl : P.le ∈ K)
    (ha : A ∈ K) (he : E ∈ K) (hf : F ∈ K)
    (ht : T ∈ K) (hs : T ⊆ I) (hv : ∃ x ∈ T, x ∈ D) :
    ∃ x ∈ T, x ∈ D ∧ x ∈ K := by
  let B := ZFSet.sep (fun q ↦ ∃ x ∈ T, ∃ a ∈ A, ZFSet.pair a x ∈ F ∧ ZFSet.pair a q ∈ E) P.P
  have hb : B ∈ K :=
    hk.sep hp (PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.pair_mem 0 1 5).and
      (PureDelta0.pair_mem 0 2 6)))) [T, A, F, E] (by simp [ht, ha, hf, he]) (fun _ _ ↦ Iff.rfl)
  obtain ⟨x, hx, hd⟩ := hv
  obtain ⟨a, ha', hax, q, hq, haq⟩ := (h x (hs hx)).mp hd
  obtain ⟨r, hrg, hr⟩ := master_hit hk hp hl hg (ccc_master hc hk hp hl P.one_mem_P)
    hg.one_mem hb ⟨_, (hh q).mp hq, ZFSet.mem_sep.mpr
      ⟨hg.subset ((hh q).mp hq), _, hx, _, ha', hax, haq⟩⟩
  obtain ⟨hrb, hrk⟩ := ZFSet.mem_inter.mp hr
  obtain ⟨y, hy, hy', b, hb', hby, hbr⟩ := hk.witness ht
    (PureDelta0.bex 1 ((PureDelta0.pair_mem 0 1 3).and (PureDelta0.pair_mem 0 4 5)))
    [A, F, r, E] (by simp [ha, hf, hrk, he])
    (P := fun x ↦ ∃ a ∈ A, ZFSet.pair a x ∈ F ∧ ZFSet.pair a r ∈ E)
    (fun _ _ ↦ Iff.rfl) (ZFSet.mem_sep.mp hrb).2
  exact ⟨_, hy', (h y (hs hy')).mpr ⟨_, hb', hby, _, (hh r).mpr hrg, hbr⟩, hy⟩

variable {P Q : ForcingPoset M.carrier}

/-- Apply reflection inside the extension by a master generic.
The witness is old and hence belongs to the original elementary model. -/
theorem Knows.meet (hk : Knows P θ K) (h₁ : PreservesOne P) (hc : Keeps P Q)
    (hq : Q.P ∈ K) (hl : Q.le ∈ K) (hj : IsGeneric P J)
    (hm : IsNGenericIn M.carrier P K p) (hp : p ∈ J)
    (hg : IsGeneric (later Q (W := (M.extend P hj).carrier)
      (subset_genericExtension _ hj.one_mem)) G)
    (hh : ∀ x, x ∈ H ↔ x ∈ G)
    (ha : A ∈ K) (he : E ∈ K) (hf : F ∈ K) (h : Represents P.P D A E F H)
    (hv : Hit J D) : Hit J (D ∩ K) := by
  have h' := NoNewReals.model_extend hj (h₁ J hj) hk.toModel hk.points hk.order hk.pow hm hp
  obtain ⟨x, hx, hd, hd'⟩ := h.reflect h' (hc J hj) hg hh (hk.sub hj hq) (hk.sub hj hl)
    (hk.sub hj ha) (hk.sub hj he) (hk.sub hj hf) (hk.filter hj)
    (fun _ hx ↦ hj.subset ((mem_genericSet hj.subset).mp hx))
    (by obtain ⟨_, hx, hd⟩ := hv; exact ⟨_, (mem_genericSet hj.subset).mpr hx, hd⟩)
  have hjx := (mem_genericSet hj.subset).mp hx
  exact ⟨_, hjx, ZFSet.mem_inter.mpr ⟨hd, hk.ground hj hm hp hk.points hd' (hj.subset hjx)⟩⟩

end TopologyByExample.Forcing.CaptureMixed
