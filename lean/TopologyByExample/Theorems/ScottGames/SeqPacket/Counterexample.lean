/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ScottGames.SeqPacket.Packets
public import TopologyByExample.Theorems.ScottGames.SeqPacket.TokenSpace

/-!
# A nonsober Fréchet–Urysohn locally compact Scott dcpo

The construction of the grid uses only the masks from the rational-height
variant of Zhengmao He’s space. There are no additional set-theoretic premises.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology
open Cardinal hiding univ

namespace TopologyByExample.SeqPacket

open PacketScott

variable {ι : Type} {s : ℚ}

theorem finite_budget (s : ℚ) (n : ℕ) :
    {i : Cell × ℕ × ℕ | cost s (index i.1 i.2.1 i.2.2) ≤ n}.Finite := by
  refine Set.Finite.of_injOn (f := fun i : Cell × ℕ × ℕ ↦ index i.1 i.2.1 i.2.2)
    (fun _ h ↦ h) ?_ (finite_cost s n)
  exact index_inj.injOn

theorem select (f : Ultrafilter ι) (u : ι → Board Level)
    (hh : ∀ i, Above (u i) s) (h : ∀ i c, Admissible (He.p s) c (row (u i) c))
    (T : ℕ → ι → Prop) (ht : ∀ n, ∀ᶠ i in (f : Filter ι), T n i) :
    ∃ (r : ℕ → ι) (A : ℕ → Board Level), (∀ n, T n (r n)) ∧
      (∀ n, Above (A n) s) ∧ (∀ n c, Admissible (He.u s) c (row (A n) c)) ∧
      Antitone A ∧ (∀ n, u (r n) ⊆ A n) ∧ (∀ z, (∀ n, z ∈ A n) ↔ z ∈ limSet f u) := by
  classical
  choose p hp he using fun c i ↦ h i c
  let goal (v : Cell × ℕ × ℕ) (i : ι) :=
    (p v.1 i).g v.2.1 v.2.2 = (limitRule f (p v.1)).g v.2.1 v.2.2
  have hseq := Can.all fun c ↦ cover_diag s c f (p c)
  obtain ⟨r, hr, hspec⟩ := hseq.pick
    (fun n i ↦ T n i ∧ ∀ v : Cell × ℕ × ℕ, cost s (index v.1 v.2.1 v.2.2) ≤ n → goal v i)
    (fun n ↦ (ht n).and ((eventually_all_finite (finite_budget s n)).mpr
      fun v _ ↦ entry f (p v.1) v.2.1 v.2.2))
  let A (n : ℕ) : Board Level :=
    {z | s < z.1.1 ∧ z.2 ∈ accept (coverRule s z.1 f (p z.1) r n)}
  refine ⟨r, A, fun n ↦ (hr n).1, fun _ _ hz ↦ hz.1, ?_, ?_, ?_, ?_⟩
  · intro n c
    by_cases hz : s < c.1
    · exact ⟨coverRule s c f (p c) r n, cover_size f (p c) (hp c) r n,
        Set.ext fun _ ↦ ⟨fun he ↦ ⟨hz, he⟩, fun h ↦ h.2⟩⟩
    rw [show row (A n) c = ∅ from eq_empty_iff_forall_notMem.mpr fun _ h ↦ hz h.1]
    exact ad_mono (He.p_lt s).le (narrow_empty s c)
  · intro m n hmn z hz
    exact ⟨hz.1, cover_anti s z.1 f (p z.1) r hmn hz.2⟩
  · intro n z hz
    refine ⟨hh _ _ hz, cover_contains f (p z.1) r n (fun j k ↦ (hr n).2 (z.1, j, k)) ?_⟩
    rw [he z.1 (r n)]
    exact hz
  intro z
  have e : accept ∘ p z.1 = fun i ↦ row (u i) z.1 := funext (he z.1)
  have ha := hspec z.1 z.2
  rw [e] at ha
  refine ⟨fun h ↦ ha.mp fun n ↦ (h n).2, fun h n ↦ ⟨?_, ha.mpr h n⟩⟩
  obtain ⟨i, h'⟩ := (show ∀ᶠ i in (f : Filter ι), z ∈ u i from h).exists
  exact hh i z h'

/-- The unconditional grid. -/
def grid : Grid Level where
  wf := wellFounded_lt
  later := level_later
  wide s := Admissible (He.u s)
  narrow s := Admissible (He.p s)
  few := few
  bound := bounded
  one := broad_one
  zero := narrow_empty
  widen := fun {s _ _} ↦ ad_mono (He.p_lt s).le
  lower := fun h ↦ ad_mono (He.gap h).le
  limit := narrow_lim
  select := select

instance : RankCodes grid where
  jump := jump
  high := jump_high
  distinguish := jump_sep

/-- The resulting Scott dcpo in ZFC. -/
abbrev Space := X grid

instance : LocallyCompactSpace Space := locally_compact grid

/-- The example realises the continuum lower bound. -/
theorem card_space : #Space = 𝔠 := by
  let e : Space → Tables grid := fun x ↦
    table grid (fun _ ↦ x.E) fun _ ↦ ⟨x.ht, x.bounds.1⟩
  have he : Function.Injective e := by
    intro x y h
    apply X.extE
    exact congrFun (code_inj (ha := fun _ ↦ ⟨x.ht, x.bounds.1⟩)
      (hb := fun _ ↦ ⟨y.ht, y.bounds.1⟩) (congrArg (code grid) h)) 0
  let f : Set ℕ → Space := fun d ↦ label (strict_empty grid 0)
    (a := jump (Classical.arbitrary Level) d) (fun _ _ h ↦ (h (0, 0)).elim)
  have hf : Function.Injective f := fun _ _ h ↦ jump_sep (congrArg (fun x : Space ↦ x.rk) h)
  rw [← two_power_aleph0, ← mk_nat, ← mk_set]
  exact le_antisymm ((mk_le_of_injective he).trans (tables_small grid)) (mk_le_of_injective hf)

/-- Every point is a limit of the same sequence, but there is no generic point. -/
theorem counterexample :
    DSpace Space ∧ ScottTopologySpace Space ∧ LocallyCompactSpace Space ∧
    FrechetUrysohnSpace Space ∧ SequentialSpace Space ∧
    (∃ u : ℕ → Space, ∀ y, Tendsto u atTop (𝓝 y)) ∧ ¬BaireSpace Space ∧ ¬SoberSpace Space :=
  ⟨inferInstance, inferInstance, inferInstance, inferInstance, inferInstance,
    ⟨peaks grid, all_limits⟩, not_baire grid, not_sober grid⟩

theorem existence : Example := grid.example_of_grid

theorem refutation : ¬∀ (Y : Type) [TopologicalSpace Y] [DSpace Y] [ScottTopologySpace Y]
    [LocallyCompactSpace Y] [SequentialSpace Y], SoberSpace Y := by
  intro h
  exact (not_sober grid) (h Space)

end TopologyByExample.SeqPacket
