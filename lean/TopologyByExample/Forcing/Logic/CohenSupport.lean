/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.CohenBits
public import TopologyByExample.Forcing.Logic.CohenSwap
public import TopologyByExample.Forcing.Logic.ForcingMaps

/-!
# A support bounds the range of any enumeration

The argument only needs the function name and its argument
to be fixed by the exchange. The condition and the result of
applying it need not be fixed. Uniqueness is used at a common
strengthening, so no global choice of a name for the output is needed.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u v

namespace TopologyByExample.Forcing

open ZFFormula

namespace BinaryCohen

open MembershipModel ForcingOrder

noncomputable section

variable {p : Condition} {a b f x : system.Name} {m i n : Nat}

/-- A bound on a finite support for f. -/
def Supports (m : Nat) (f : system.Name) : Prop :=
  ∀ σ : Permutation, σ.Fixes m → system.rename σ.admitted f = f

theorem supported (f : system.Name) : ∃ m, Supports m f := by
  obtain ⟨m, h⟩ := f.property.supported
  exact ⟨m, fun σ hσ => Subtype.ext (h σ hσ)⟩

theorem Supports.bounds (hf : Supports m f) (hx : Supports m x)
    (h : Maps.forcing system.model p a b f)
    (he : Edge.forcing system.model p f x (real i)) : i < m := by
  apply Classical.byContradiction
  intro hn
  obtain ⟨σ, hσ, hi, q, hq, hq'⟩ := move_outside p (Nat.le_of_not_gt hn)
  have hm := he.rename (system.action σ.admitted)
  simp only [Symmetries.action, hf σ hσ, hx σ hσ, rename_real] at hm
  exact distinct hi ((h.mono hq).unique (hm.mono hq') (he.mono hq) (system.forces_zf q).named)

/-- A name for a sequence of Cohen reals takes values in
a fixed finite list, even below further strengthenings. -/
theorem Supports.read (hf : Supports m f) (h : Maps.forcing system.model p omega reals f)
    (n : Nat) : order.DenseBelow p (fun q => ∃ i, i < m ∧
      Edge.forcing system.model q f (num n) (real i)) := by
  apply (h.total (num_mem p n)).bind
  rintro q hq ⟨x, hx, he⟩
  apply (Symmetries.read_range invariant hx).map
  rintro r hr ⟨i, hi⟩
  have he' := (he.mono hr).subst (system.model.eq_refl _ _) (system.model.eq_refl _ _) hi
  have hs : Supports m (num n) := fun σ _ => rename_num σ n
  exact ⟨i, hf.bounds hs (h.mono (order.trans hr hq)) he', he'⟩

end

end BinaryCohen

end TopologyByExample.Forcing
