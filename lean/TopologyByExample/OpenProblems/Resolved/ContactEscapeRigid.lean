/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.ContactEscapeSeq
public import TopologyByExample.OpenProblems.Resolved.ContactOrbit
public import TopologyByExample.OpenProblems.Resolved.ContactMarker
public import TopologyByExample.Theorems.HomeomorphismGroupProperties

/-!
# A realisation with discontinuous inversion

Keep the translates of the marked ultrafilter, and add the translates of
the images of one independent ultrafilter along the escaping permutations.
The family is still countable, hence compact sets are finite. The permutations
converge to the identity along this ultrafilter but their inverses do not.
None of the new ultrafilters can be a pushforward of the marked one, so the
rigidity argument still works.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

open Set Filter Topology
open TopologyByExample.Spaces

namespace TopologyByExample.OpenProblems.Resolved.ContactRigid

variable {G X : Type} [Group G] [MulAction G X]

private def act [TopologicalSpace X] (hc : ∀ g : G, Continuous (fun x : X ↦ g • x))
    (g : G) : X ≃ₜ X where
  toFun x := g • x
  invFun x := g⁻¹ • x
  left_inv := inv_smul_smul g
  right_inv := smul_inv_smul g
  continuous_toFun := hc g
  continuous_invFun := hc _

private theorem obstruction [TopologicalSpace X]
    (hc : ∀ g : G, Continuous (fun x : X ↦ g • x))
    (finite : ∀ K : Set X, IsCompact K → K.Finite)
    (u : ℕ → G) (q : Ultrafilter ℕ)
    (conv : ∀ x : X, Tendsto (fun n ↦ u n • x) (q : Filter ℕ) (𝓝 x))
    {U : Set X} (ho : IsOpen U) {z : X} (hz : z ∈ U)
    (bad : ∀ n, (u n)⁻¹ • z ∉ U) : ¬ CompactOpenHomeoGroup X := by
  intro h
  let : TopologicalSpace (X ≃ₜ X) := compactOpenHomeoTopology X
  let e (n : ℕ) := act hc (u n)
  have hlim : Tendsto e (q : Filter ℕ) (𝓝 (Homeomorph.refl X)) := by
    rw [nhds_induced, tendsto_comap_iff, ContinuousMap.tendsto_nhds_compactOpen]
    intro K hk V hv hkv
    filter_upwards [(eventually_all_finite (finite K hk)).mpr
      (fun x hx ↦ (conv x).eventually (hv.mem_nhds (show x ∈ V from hkv hx)))] with n hn
    exact fun x hx ↦ hn x hx
  have hinv := (h.continuous_symm.tendsto (Homeomorph.refl X)).comp hlim
  rw [nhds_induced, tendsto_comap_iff, ContinuousMap.tendsto_nhds_compactOpen] at hinv
  obtain ⟨n, hn⟩ := (hinv {z} isCompact_singleton U ho
    (by rintro _ rfl; exact hz)).exists
  exact bad n (hn (mem_singleton z))

/-- Turn a sequence of permutations into a compact-open obstruction, keeping
control of the full homeomorphism group. -/
public theorem escape_from_sequence [Countable G] [Countable X] [Infinite X]
    {D : Set X} {R : X → X → Prop} (trans : ∀ x y : X, ∃ g : G, g • x = y)
    (eqv : Equivalence R) (inv : ∀ (g : G) (x y : X), R x y → R (g • x) (g • y))
    (fin : ∀ g : G, g ≠ 1 → {x ∈ D | R (g • x) x}.Finite)
    {z : X} {c : X → Color} (u : ℕ → G) (r : Rich G c D)
    (sep : @Separation X (coarse G c) R) (hz : (c z).2 = 0)
    (bad : ∀ n, c ((u n)⁻¹ • z) = (2, 2))
    (inj : ∀ x : X, ∃ N, InjOn (fun n ↦ u n • x) (Ici N))
    (conv : ∀ x : X, Tendsto (fun n ↦ u n • x) atTop (@nhds X (coarse G c) x))
    (marks : ∀ (a : G) (x : X), ∀ᶠ n in atTop, (c (a • u n • x)).2 = 0)
    (P : TopologicalSpace X → Prop)
    (keep : letI := coarse G c
            ∀ F : Set (Ultrafilter X), ThinTopology.Hits F → P (ThinTopology.topology F)) :
    ∃ t : TopologicalSpace X, P t ∧ PreconnectedSpace X ∧
      (∀ g : G, Continuous (fun x : X ↦ g • x)) ∧
      (∀ e : X ≃ₜ X, ∃ g : G, ∀ x, e x = g • x) ∧
      (∀ K : Set X, IsCompact K → K.Finite) ∧ ¬ CompactOpenHomeoGroup X := by
  let := coarse G c
  obtain ⟨p, hf, hl, hcat, ha, hmark⟩ := marker r z
  obtain ⟨q, hq, hq'⟩ := independent p
  let w (a : G) (x : X) (n : ℕ) := a • u n • x
  have aux (a : G) (x : X) : (q.map (w a x) : Filter X) ≤ cofinite ∧
      ∀ g : X → X, q.map (w a x) ≠ p.map g := by
    obtain ⟨N, hN⟩ := inj x
    exact hq' _ ⟨N, fun _ hi _ hj e ↦ hN hi hj (MulAction.injective a e)⟩
  let F := range (fun g : G ↦ p.map (fun x ↦ g • x)) ∪
    range (fun j : G × X ↦ q.map (w j.1 j.2))
  have count : F.Countable := (countable_range _).union (countable_range _)
  have hp : p ∈ F := .inl ⟨1, by simp⟩
  have hw (x : X) : q.map (fun n ↦ u n • x) ∈ F :=
    .inr ⟨(1, x), by simp [w]⟩
  have stable (g : G) : ∀ v ∈ F, v.map (fun x ↦ g • x) ∈ F := by
    rintro _ (⟨a, rfl⟩ | ⟨⟨a, x⟩, rfl⟩)
    · exact .inl ⟨g * a, by simp [Function.comp_def, mul_smul]⟩
    exact .inr ⟨(g * a, x), by simp [Function.comp_def, mul_smul, w]⟩
  have free : ThinTopology.Free F := by
    rintro _ (⟨a, rfl⟩ | ⟨⟨a, x⟩, rfl⟩)
    · exact (MulAction.injective a).tendsto_cofinite.mono_left hf
    exact (aux a x).1
  have lim : ∀ v ∈ F, ∃ x, (v : Filter X) ≤ 𝓝 x := by
    rintro _ (⟨a, rfl⟩ | ⟨⟨a, x⟩, rfl⟩)
    · exact ⟨a • z, ((coarse_shift c a).tendsto z).mono_left hl⟩
    exact ⟨a • x, (((coarse_shift c a).tendsto x).comp (conv x)).mono_left hq⟩
  have hits : ThinTopology.Hits F := by
    rintro V hv ⟨x, hx⟩
    exact ⟨_, hw x, (conv x).mono_left hq (hv.mem_nhds hx)⟩
  have m (v : Ultrafilter X) (hv : v ∈ F) : v = p ∨ {x | (c x).2 = 0} ∈ v := by
    rcases hv with ⟨a, rfl⟩ | ⟨⟨a, x⟩, rfl⟩
    · by_cases e : a = 1
      · exact .inl (by simp [e])
      exact .inr (Ultrafilter.mem_map.mpr (hmark a e))
    exact .inr (Ultrafilter.mem_map.mpr (hq (marks a x)))
  have iso (v : Ultrafilter X) (hv : v ∈ F) (h : {x | (c x).2 = 1} ∈ v) : v = p := by
    rcases m v hv with e | he
    · exact e
    obtain ⟨x, hx, hy⟩ := Ultrafilter.nonempty_of_mem (inter_mem h he)
    exact (one_ne_zero ((show (c x).2 = 1 from hx).symm.trans hy)).elim
  let U := {x | (c x).2 ≠ 2}
  have test : ThinTopology.Large F U := by
    intro v hv
    rcases m v hv with rfl | he
    · exact mem_of_superset ha fun x hx ↦ by
        change (c x).2 ≠ 2; rw [show (c x).2 = 1 from hx]; decide
    exact mem_of_superset he fun x hx ↦ by
      change (c x).2 ≠ 2; rw [show (c x).2 = 0 from hx]; decide
  have ho : @IsOpen X (ThinTopology.topology F) U :=
    (ThinTopology.isOpen_iff F).mpr fun x hx ↦
      ⟨univ, _, isOpen_univ, mem_univ x, test, hx, inter_subset_right⟩
  have cont (g : G) : @Continuous X X (ThinTopology.topology F) (ThinTopology.topology F)
      (fun x ↦ g • x) := ThinTopology.continuous F (coarse_shift c g) (stable g)
  have contact := coarse_contact r
  refine ⟨ThinTopology.topology F, keep F hits, connected_refinement contact hits, cont,
    rigidity eqv inv sep contact fin (coarse_shift c) free hits lim stable (trans z)
      hp hl hcat ha iso ?_,
    (fun _ ↦ ThinTopology.finite F count free),
    @obstruction G X _ _ (ThinTopology.topology F) cont
      (fun _ ↦ ThinTopology.finite F count free) u q
      (fun x ↦ ThinTopology.le_nhds F (hw x) ((conv x).mono_left hq))
      U ho z ?_ ?_⟩
  · rintro _ (⟨a, rfl⟩ | ⟨⟨a, x⟩, rfl⟩) _ _ _ ⟨f, h⟩
    · exact ⟨a, rfl⟩
    exact ((aux a x).2 f h).elim
  · change (c z).2 ≠ 2
    rw [hz]
    decide
  intro n
  change ¬(c ((u n)⁻¹ • z)).2 ≠ 2
  rw [bad]
  simp

/-- Use an escaping inverse test to realise the action with discontinuous inversion. -/
public theorem escape_on [Countable G] [Countable X] [Infinite X] {D : Set X} (hd : D.Infinite)
    (trans : ∀ x y : X, ∃ g : G, g • x = y)
    (fin : ∀ g : G, g ≠ 1 → {x ∈ D | g • x = x}.Finite)
    {z : X} (esc : Escape G z) :
    ∃ (_ : TopologicalSpace X), T2Space X ∧ PreconnectedSpace X ∧
      (∀ g : G, Continuous (fun x : X ↦ g • x)) ∧
      (∀ e : X ≃ₜ X, ∃ g : G, ∀ x, e x = g • x) ∧
      ¬ CompactOpenHomeoGroup X := by
  obtain ⟨c, u, r, sep, hz, bad, inj, conv, marks⟩ := escape_sequence hd trans fin esc
  let := coarse G c
  have : T2Space X := coarse_t2 sep
  obtain ⟨t, ht, hp, hc, he, _, hn⟩ := escape_from_sequence (R := Eq) trans
    ⟨fun _ ↦ rfl, Eq.symm, Eq.trans⟩ (fun g _ _ h ↦ congrArg (fun x ↦ g • x) h)
    fin u r separation_eq (show (c z).2 = 0 by rw [hz]) bad inj conv marks
    (fun t ↦ @T2Space X t) (fun F _ ↦ ThinTopology.t2 F)
  exact ⟨t, ht, hp, hc, he, hn⟩

end TopologyByExample.OpenProblems.Resolved.ContactRigid
