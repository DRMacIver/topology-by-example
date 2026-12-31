/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.BohrLayers.Problem

/-!
# Homomorphisms with finite kernel

Finite kernels are stable under products and composition. The
finite iterate lemma applied to the identity on the kernel also
lets us check finiteness just on the prime torsion subgroups.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.BohrMonos

open BohrLayers

variable {A B C D : Type} [AddCommGroup A] [AddCommGroup B] [AddCommGroup C] [AddCommGroup D]

theorem ker_of_injective {f : A →+ B} (h : Injective f) : Finite f.ker := by
  rw [(AddMonoidHom.ker_eq_bot_iff f).mpr h]
  infer_instance

theorem ker_prod {f : A →+ B} {g : C →+ D} (hf : Finite f.ker) (hg : Finite g.ker) :
    Finite (f.prodMap g).ker := by
  let a (x : (f.prodMap g).ker) : f.ker × g.ker :=
    (⟨x.val.1, congrArg Prod.fst x.property⟩, ⟨x.val.2, congrArg Prod.snd x.property⟩)
  exact Finite.of_injective a (fun _ _ h ↦ Subtype.ext (Prod.ext
    (congrArg (fun y ↦ y.1.val) h) (congrArg (fun y ↦ y.2.val) h)))

theorem ker_comp {f : A →+ B} {g : B →+ C} (hg : Finite g.ker) (hf : Finite f.ker) :
    Finite (g.comp f).ker := by
  let L := (g.comp f).ker
  let a : L →+ g.ker := (f.comp L.subtype).codRestrict _ (fun x ↦ x.property)
  apply (AddMonoidHom.finite_iff_finite_ker_range a).mpr
  exact ⟨Finite.of_injective (fun x : a.ker ↦ (⟨x.val.val, congrArg Subtype.val
    (show a x.val = 0 from x.property)⟩ : f.ker))
    (fun _ _ h ↦ Subtype.ext (Subtype.ext (congrArg (fun z : f.ker ↦ z.val) h))),
    inferInstance⟩

theorem ker_prime {N : ℕ} (hn : N ≠ 0) (hD : ∀ x : D, N • x = 0)
    {f : ∀ p : N.primeFactors, killed D p.val →+ killed A p.val}
    (h : ∀ p, Finite (f p).ker) {F : D →+ A}
    (hf : ∀ (p : N.primeFactors) (x : killed D p.val), F x.val = (f p x).val) :
    Finite F.ker := by
  have h₁ (p) (hp : p ∈ N.primeFactors) : Finite (killed F.ker p) := by
    let q : N.primeFactors := ⟨p, hp⟩
    let a (x : killed F.ker p) : killed D q.val := ⟨x.val.val, congrArg Subtype.val
      (show p • x.val = 0 from x.property)⟩
    have ha (x) : a x ∈ (f q).ker :=
      Subtype.ext ((hf q (a x)).symm.trans x.val.property)
    exact Finite.of_injective (fun x ↦ (⟨a x, ha x⟩ : (f q).ker))
      (fun _ _ he ↦ Subtype.ext (Subtype.ext
        (congrArg (fun z ↦ z.val.val) he)))
  obtain ⟨n, hfin⟩ := finite_iterate (AddMonoidHom.id F.ker) hn
    (S := univ) (fun x _ ↦ Subtype.ext (hD x.val)) (fun p hp ↦
      (Set.finite_coe_iff.mp (h₁ p hp)).image _)
  apply Set.finite_univ_iff.mp
  simpa using hfin

end TopologyByExample.OpenProblems.Resolved.BohrMonos
