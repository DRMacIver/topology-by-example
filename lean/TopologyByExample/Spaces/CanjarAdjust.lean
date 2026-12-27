/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CanjarFlip
public import TopologyByExample.Spaces.CanjarMotions
import all TopologyByExample.Theorems.ReznichenkoUltrafilter

/-!
# Extending a finite matching

Local flips in a deep enough cylinder fix a finite list of previously
matched points. The target can be chosen in any dense set of thick points.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.Canjar

variable {p : Ultrafilter ℕ} {J : Type} [Countable J] {A : Set ℕ}

namespace Motion

/-- Flipping the differences of two thick points on a common cylinder
gives a controlled permutation. -/
noncomputable def patch {a b : Power p J} {m : ℕ} (h : Near m a b)
    (ha : Thick A a) (hb : Thick A b) : Motion p J A where
  bij := (localFlip_involutive h).toPerm
  respects n x y := by
    change Near n (localFlip m a b x) (localFlip m a b y) ↔ Near n x y
    refine ⟨fun hn ↦ ?_, localFlip_respects h⟩
    simpa only [localFlip_involutive h _] using localFlip_respects h hn
  control j := (ha.finite_changes hb j).subset fun k hk ↦
    ⟨hk.1, fun he ↦ hk.2 (localFlip_fixed m j k he)⟩

/-- Send one additional point to a dense set, keeping all protected images,
all prescribed initial segments and the protected columns. -/
theorem adjust (f : Motion p J A) {K E : Set (Power p J)}
    (hK : K.Finite) (hke : MapsTo f.bij K E) (hE : Dense E)
    (ha : ∀ y ∈ E, Thick A y) {x : Power p J} (hx : Thick A x)
    (n : ℕ) {F : Set ℕ} (hF : F.Finite) :
    ∃ (g : Motion p J A) (T : Set ℕ), T.Finite ∧ Disjoint T F ∧ Update n (A \ T) f g ∧
      EqOn g.bij f.bij K ∧ g.bij x ∈ E := by
  by_cases h : x ∈ K
  · exact ⟨f, ∅, finite_empty, empty_disjoint _, Update.refl _ _ _, fun _ _ ↦ rfl, hke h⟩
  let a := f.bij x
  have ho : IsOpen (f.bij '' K)ᶜ := (hK.image _).isClosed.isOpen_compl
  have hm : a ∈ (f.bij '' K)ᶜ := fun ⟨_, hu, he⟩ ↦ h (f.bij.injective he ▸ hu)
  obtain ⟨r, hr⟩ := box_inside ho hm
  obtain ⟨m, hl, hk⟩ := keep_at_depth (p := p) (J := J) n hF
  let d := max r m
  obtain ⟨b, hb, hbE⟩ := hE.inter_open_nonempty _ (isOpen_box d a) ⟨a, Near.refl d a⟩
  have hab : Near d a b := hb
  have hta : Thick A a := f.thick hx
  have htb := ha b hbE
  obtain ⟨T, ht, hd, hkeep⟩ := changes hta htb (hk _ _ (hab.lower (le_max_right _ _)))
  let g := f.chain (patch hab hta htb)
  refine ⟨g, T, ht, hd, ⟨fun y ↦ (localFlip_near hab (f.bij y)).lower
    (hl.trans (le_max_right _ _)), ?_⟩, ?_, ?_⟩
  · intro j hj k hk he y
    exact (localFlip_fixed d j k (hkeep j hj k hk) (f.bij y)).trans (he y)
  · intro y hy
    have he : ¬Near d a (f.bij y) := fun h ↦
      hr (h.lower (le_max_left _ _)) (mem_image_of_mem _ hy)
    change localFlip d a b (f.bij y) = f.bij y
    exact ite_eq_right he
  · change localFlip d a b a ∈ E
    rw [localFlip_self]
    exact hbE

end Motion

end TopologyByExample.Canjar
