/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.Masters.Prune
public import TopologyByExample.Forcing.Capture.Mixed.Twins.Bridge
public import TopologyByExample.Forcing.Capture.Mixed.Twins.Twin

/-!
# Common labels carry identical marks

On any tree that both models contain, every mark on one side occurs
on the other. This includes trees appearing only in promises.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureMarks

open TransitiveModel PPointLimit TreePoset CaptureEvents

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W] {P : ForcingPoset V}
  {A B C D E F I J K L R S T U X Y Z : ZFSet.{u}}
  {a b c d e f g h i j k l m n p q r s t u v w x y z α β γ δ η θ ξ : ZFSet.{u}}
  {G : Set ZFSet.{u}}

open ProperIteration

variable {K₁ K₂ N N' Q Q₁ Q₂ : ZFSet.{u}}

/-- The second set of marks adds nothing on the trees of the first model. -/
def Shared (K a b : ZFSet.{u}) := ∀ T x, ZFSet.pair T x ∈ b → T ∈ K → ZFSet.pair T x ∈ a

/-- The inverse isomorphism transports the series in the opposite direction. -/
theorem Mirrors.inverse (hm : Mirrors h Q₁ Q₂)
    (hs : Q₁ ⊆ K₁) (hi : ∀ x ∈ K₁, apply i (apply h x) = x) :
    Mirrors i Q₂ Q₁ := by
  intro p
  refine ⟨fun hp ↦ ⟨_, (hm _).mpr ⟨p, hp, rfl⟩, hi p (hs hp)⟩, ?_⟩
  rintro ⟨q, hq, rfl⟩
  obtain ⟨p, hp, rfl⟩ := (hm q).mp hq
  rwa [hi p (hs hp)]

/-- The image series has exactly the transported marks. -/
theorem Twin.marks_preimage (J₀ : Twin P A θ K₁ K₂ h) (hm : Mirrors h Q₁ Q₂)
    (h₁ : Series P A Q₁) (h₂ : Series P A Q₂) (hs : Q₁ ⊆ K₁)
    (hc : c ∈ CaptureMarks.marks Q₂) :
    ∃ d ∈ CaptureMarks.marks Q₁, apply h d = c := by
  obtain ⟨b, H, hq, hc⟩ := h₂.mark hc
  obtain ⟨p, hp, he⟩ := (hm _).mp hq
  obtain ⟨a, F, rfl⟩ := unpack (h₁.sub hp)
  rw [J₀.map_pack (h₁.sub hp) (hs hp)] at he
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (ZFSet.pair_inj.mp he).2
  have hak := (J₀.model₁.unpair (J₀.model₁.unpair (hs hp)).2).1
  have hac := ((pack_mem J₀.family).mp (h₁.sub hp)).small
  obtain ⟨d, hd, he⟩ := (J₀.mem_image hak hac).mp hc
  exact ⟨d, (includes hp).1 hd, he⟩

/-- A mark on a shared label in the second series already belongs to the first series. -/
theorem Twin.shared (J₀ : Twin P A θ K₁ K₂ h) (hm : Mirrors h Q₁ Q₂)
    (h₁ : Realized P A (Model.height V K₁) Q₁)
    (h₂ : Realized P A (Model.height V K₂) Q₂) (hs : Q₁ ⊆ K₁) :
    Shared K₁ (marks Q₁) (marks Q₂) := by
  intro T x hx htk
  obtain ⟨d, hd, he⟩ := J₀.marks_preimage hm h₁.toSeries h₂.toSeries hs hx
  have hn := h₁.condition.nodes hd
  have hdk := h₁.toSeries.model_marks J₀.family J₀.model₁ hs hd
  obtain ⟨S, hs', y, hy, rfl⟩ := mem_nodes.mp hn
  rw [J₀.node hn hdk] at he
  obtain ⟨he', rfl⟩ := ZFSet.pair_inj.mp he
  obtain rfl := tree_eq J₀.toIsoPair (pair_mem_nodes.mp (h₂.condition.nodes hx)).1
    htk hs' (J₀.model₁.unpair hdk).1 he'.symm
  exact hd

/-- Marks from another model cannot interfere with a protected path on a shared label. -/
theorem Shared.free (h : Shared K a b) (hf : Free s a)
    (hs : ∀ T x, ZFSet.pair T x ∈ s → T ∈ K) : Free s (a ∪ b) := by
  intro d hd c hc hle
  rcases ZFSet.mem_union.mp hc with he | he
  · exact hf _ hd _ he hle
  obtain ⟨_, _, rfl, _, _, rfl, rfl, hxy⟩ := hle
  exact hf _ hd _ (h _ _ he (hs _ _ hd)) (nodeLe_pair.mpr ⟨rfl, hxy⟩)

/-- On a model promise, adding the second set of marks preserves room. -/
theorem Shared.room (h : Shared K a b) (hk : Model V θ K)
    (hp : Parameters P A K) (hz : Z ∈ K) (hpz : Promise P A Z) (hr : Room P Z a δ) :
    Room P Z (a ∪ b) δ := by
  intro p hp'
  obtain ⟨q, hq, hqp, s, hs, he, hf⟩ := hr _ hp'
  exact ⟨_, hq, hqp, _, hs, he, h.free hf (fun _ _ h ↦ hpz.model hk hp hz he h)⟩

end TopologyByExample.Forcing.CaptureMarks
