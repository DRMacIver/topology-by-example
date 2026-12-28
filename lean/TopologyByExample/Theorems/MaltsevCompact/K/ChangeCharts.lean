/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MaltsevCompact.K.Composition

/-!
# Comparing clutch data along an isomorphism

An isomorphism of the glued bundles gives two changes of chart on
closed disks. Restricting to concentric circles gives a homotopy to
changes of chart that depend only on the base point.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MaltsevCompact.K

open scoped unitInterval

variable {G : Type} [Group G] {X : Base G} {E F : Bundle X} {χ : G →* Circle}

variable {H J : Bundle X} {a : Clutch χ E F} {b : Clutch χ H J}
  {P Q : Bundle (X.prod (sphere χ))}

/-- Transfer a display along an isomorphism of the global bundles. -/
def Display.transfer (d : Display a P) (f : Bridge P Q) : Display a Q where
  lo := d.lo.trans (f.pull _)
  hi := d.hi.trans (f.pull _)
  seam x z v h := by
    change f.f.a (x, inside (rim z)) (d.lo.f.a (x, rim z) v) =
      f.f.a (x, outside (rim z)) (d.hi.f.a (x, rim z) (a.f.a (x,z) v))
    rw [agree_rim, d.seam x z v h]

/-- Changes of chart relating two descriptions of one global bundle. -/
theorem Display.change (d : Display a P) (e : Display b P) :
    ∃ (l : Bridge (E.over (disk χ)) (H.over (disk χ)))
      (r : Bridge (J.over (disk χ)) (F.over (disk χ))),
      ∀ (x : X) (z : Circle) (v : E.V), E.p x v = v →
        r.f.a (x, rim z) (b.f.a (x,z) (l.f.a (x,rim z) v)) = a.f.a (x,z) v := by
  let l := d.lo.trans e.lo.symm
  let r := e.hi.trans d.hi.symm
  refine ⟨l, r, fun x z v hv ↦ ?_⟩
  let w := l.f.a (x, rim z) v
  have hw : H.p x w = w := l.f.maps (x, rim z) v hv
  have he : e.lo.f.a (x, rim z) w = d.lo.f.a (x, rim z) v :=
    e.lo.right _ _ (d.lo.f.maps (x, rim z) v hv)
  change d.hi.r.a (x, rim z) (e.hi.f.a (x, rim z) (b.f.a (x,z) w)) = _
  rw [← e.seam x z w hw, he, d.seam x z v hv]
  exact d.hi.left _ _ (a.f.maps (x,z) v hv)

/-- Projection onto the image is an identity arrow on the bundle. -/
def Bridge.project (E : Bundle X) : Bridge E E :=
  ⟨⟨E.p, E.cont, fun x v _ ↦ E.idem x v, fun g x v _ ↦ E.equiv g x v⟩,
    .ident _, fun _ _ h ↦ h, fun _ _ h ↦ h⟩

/-- Restrict a disk to its concentric circles. -/
def concentric (X : Base G) (χ : G →* Circle) :
    Base.Map (X.cylinder.prod (equator χ)) (X.prod (disk χ)) where
  toFun p := (p.1.2, shrink p.1.1 (rim p.2))
  cont := continuous_fst.snd.prodMk (continuous_shrink.comp
    (continuous_fst.fst.prodMk ((boundary χ).cont.comp continuous_snd)))
  equiv g p := Prod.ext rfl ((congrArg (shrink p.1.1) ((boundary χ).equiv g p.2)).trans
    (shrink_eq p.1.1 (χ g) (rim p.2)))

/-- Homotopy induced by changes of disk charts. -/
theorem Display.homotopy (d : Display a P) (e : Display b Q) (h : P.Iso Q) :
    ∃ (l : Bridge E H) (r : Bridge J F) (c : Clutch χ E.cyl F.cyl),
      (∀ (x : X) (z : Circle) (v : E.V), c.f.a ((0,x),z) v =
        r.f.a x (b.f.a (x,z) (l.f.a x v))) ∧
      ∀ (x : X) (z : Circle) (v : E.V), c.f.a ((1,x),z) v = a.f.a (x,z) (E.p x v) := by
  obtain ⟨f⟩ := Bridge.nonempty h
  obtain ⟨l,r,he⟩ := (d.transfer f).change e
  let a₀ := (Bridge.project E).trans (l.pull (centre X χ))
  let b₀ := r.pull (centre X χ)
  let j := concentric X χ
  let c : Clutch χ E.cyl F.cyl := (((Bridge.project _).trans
    (l.pull j)).trans (b.pull (omitTime X χ))).trans (r.pull j)
  refine ⟨a₀, b₀, c, ?_, ?_⟩
  · intro x z v
    change r.f.a (x, shrink 0 (rim z))
      (b.f.a (x,z) (l.f.a (x, shrink 0 (rim z)) (E.p x v))) = _
    rw [shrink_zero]
    rfl
  · intro x z v
    change r.f.a (x, shrink 1 (rim z))
      (b.f.a (x,z) (l.f.a (x, shrink 1 (rim z)) (E.p x v))) = _
    rw [shrink_one]
    exact he x z _ (E.idem x v)

end TopologyByExample.MaltsevCompact.K
