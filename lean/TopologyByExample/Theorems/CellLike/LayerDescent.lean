/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.ProductDescent
public import TopologyByExample.Theorems.CellLike.AttachmentProduct

/-!
# Simultaneous extension over one layer of a bundle

On the base, attach copies of a fixed cell along j. On the
total space, attach the same cells crossed with the fibre.
Compatible homotopies on the old layer extend independently
on each such product and then glue.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

variable {A D B B' E E' F' Z : SSet.{0}} {I : Type}
  {j : D ⟶ A} {e : E ⟶ E'} {b : B ⟶ B'}

/-- Two layers over one another with a specified fibre. -/
structure BundleLayer (U : Attachment j b I) (V : Attachment (j ▷ F') e I)
    (f : E ⟶ B) (f' : E' ⟶ B') : Prop where
  square : e ≫ f' = f ≫ b
  face : ∀ i, V.face i ≫ f = fst _ _ ≫ U.face i
  cell : ∀ i, V.cell i ≫ f' = fst _ _ ≫ U.cell i

namespace BundleLayer

variable {U : Attachment j b I} {V : Attachment (j ▷ F') e I}
  {f : E ⟶ B} {f' : E' ⟶ B'} {p : Simplex 0 ⟶ F'} (H : BundleLayer U V f f')
  (hp : Good Z p) (hz : Moves Z) [Mono j] (u : E' ⟶ Z) (a : B ⟶ Z)
  (s : Track (e ≫ u) (f ≫ a))

include H hp hz s

theorem on_cell (i : I) : ∃ c : A ⟶ Z, j ≫ c = U.face i ≫ a ∧
    ∃ t : Track (V.cell i ≫ u) (fst _ _ ≫ c),
      Simplex 1 ◁ (j ▷ F') ≫ t.hom = Simplex 1 ◁ V.face i ≫ s.hom := by
  let r := s.pre (V.face i)
  refine hp.over_product hz (V.cell i ≫ u) (U.face i ≫ a) ⟨r.hom, ?_, ?_⟩
  · rw [r.start, ← Category.assoc, V.comm, Category.assoc]
  · rw [r.finish, ← Category.assoc, H.face, Category.assoc]

theorem extend [Mono b] [Mono e] :
    ∃ w : B' ⟶ Z, b ≫ w = a ∧ ∃ t : Track u (f' ≫ w), Simplex 1 ◁ e ≫ t.hom = s.hom := by
  choose c hc t ht using H.on_cell hp hz u a s
  obtain ⟨w, hw, hw'⟩ := U.glue a c (fun i ↦ (hc i).symm)
  obtain ⟨l, hl, hl'⟩ := V.glue_under (Simplex 1) s.hom (fun i ↦ (t i).hom)
    (fun i ↦ (ht i).symm)
  have hs (k : Fin 2) :
      e ≫ along k _ ≫ l = along k _ ≫ s.hom := by
    rw [← Category.assoc, ← along_map, Category.assoc, hl]
  have hv (k : Fin 2) (i : I) :
      V.cell i ≫ along k _ ≫ l = along k _ ≫ (t i).hom := by
    rw [← Category.assoc, ← along_map, Category.assoc, hl']
  refine ⟨w, hw, ⟨l, V.ext ((hs 0).trans s.start) (fun i ↦ (hv 0 i).trans (t i).start),
    V.ext ?_ ?_⟩, hl⟩
  · rw [hs, s.finish, ← Category.assoc e, H.square, Category.assoc, hw]
  · intro i
    rw [hv, (t i).finish, ← Category.assoc (V.cell i), H.cell, Category.assoc, hw']

end BundleLayer

end TopologyByExample.CellLike
