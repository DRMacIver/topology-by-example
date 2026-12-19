/-
Copyright (c) 2026 Sohail Farhangi, Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Sohail Farhangi, Evgenii Pavlov

Adapted from Sohail Farhangi's Lean-Certificates, produced by OpenAI Codex.
Modified for Topology by Example by OpenAI Codex (GPT-6) under the direction
of Evgenii Pavlov. See README.md for the source revision and port details.
-/
module
public import Katznelson.Localization

/-! Dimension extension. Two localized resets suffice when the new
join factor is a circle; there is no need to find a section over S³. -/
@[expose] public section
noncomputable section
namespace Katznelson.Sphere
open Spin

structure Bridge (s l : ℕ) where
  g : Time → Torus → Spin → Spin
  cont : Continuous (fun x : Time × Torus × Spin => g x.1 x.2.1 x.2.2)
  start : ∀ u v x, g 0 u x = g 0 v x
  finish : ∀ u x y, g 1 u x = g 1 u y
  equiv : ∀ a : Torus, s • a = 0 → ∀ t u x,
    g t (a+u) (rot a * x) = rot (l • a) * g t u x

theorem bridge_exists {m : ℕ} (hm : 0 < m) :
    Nonempty (Bridge (m^4) (m^3)) := by
  obtain ⟨H⟩ := reset_exists (m*m)
  obtain ⟨K⟩ := reset_exists m
  have hs : 0 < m^4 := by positivity
  obtain ⟨A⟩ := localize (k := 1) hs H (by
    intro a ha
    rw [one_smul,show m*m*(m*m) = m^4 by ring,ha])
  obtain ⟨B⟩ := localize (k := m*m) hs K (by
    intro a ha
    rw [← mul_smul,show m*m*(m*m) = m^4 by ring,ha])
  let v := part (m^4) (clip (1/2))
  let G (t : Time) (u : Torus) (x : Spin) := B.g t (u+v) (A.g t u x)
  refine ⟨⟨G,?_,?_,?_,?_⟩⟩
  · have hc : Continuous (fun x : Time × Torus × Spin => x.2.1 + v) :=
      continuous_snd.fst.add continuous_const
    exact B.cont.comp (continuous_fst.prodMk (hc.prodMk A.cont))
  · intro u w x
    simp only [G,B.start,A.start]
  · intro u x y
    unfold G
    rcases arcs_cover hs u with h | h
    · rw [A.finish u h x y]
    exact B.finish _ h _ _
  intro a ha t u x
  have he := A.equiv a ha t u x
  rw [one_smul] at he
  unfold G
  rw [he,add_assoc,B.equiv a ha,← mul_smul,show m*(m*m) = m^3 by ring]

end Katznelson.Sphere
end
