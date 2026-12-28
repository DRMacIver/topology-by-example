/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.FrBCurveSpace
public import TopologyByExample.OpenProblems.Resolved.DoubleCover
import TopologyByExample.OpenProblems.Resolved.CurveLadder
import Mathlib.Topology.UrysohnsLemma
import Mathlib.Tactic

/-!
# Local cut points and circle valued maps of the homogeneous curve

The curve of the sequence of finite graphs in which each edge is replaced by four edges has no
local cut points. Each of its cylinders contains the support of a map to the circle which is not a
double on the cylinder.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved

namespace EvenCovers

/-- It suffices to find connected punctured neighbourhoods. -/
theorem noLocalCut_of_nhds {Y : Type*} [TopologicalSpace Y] [T1Space Y] [LocallyConnectedSpace Y]
    (h : ∀ (y : Y), ∀ O ∈ 𝓝 y, ∃ U ⊆ O, U ∈ 𝓝 y ∧ IsPreconnected (U \ {y})) : NoLocalCut Y := by
  intro y O hO
  obtain ⟨U, hUO, hU, hUp⟩ := h y (interior O) (interior_mem_nhds.2 hO)
  by_cases hne : (U \ {y}).Nonempty
  · obtain ⟨x, hx⟩ := hne
    have hG : IsOpen (interior O \ {y}) := isOpen_interior.sdiff isClosed_singleton
    let V := connectedComponentIn (interior O \ {y}) x
    have hUV : U \ {y} ⊆ V := hUp.subset_connectedComponentIn hx (sdiff_subset_sdiff_left hUO)
    have hVG : V ⊆ interior O \ {y} := connectedComponentIn_subset _ _
    have hins : insert y V = V ∪ interior U := by
      ext z
      constructor
      · rintro (rfl | hz)
        exacts [Or.inr (mem_interior_iff_mem_nhds.2 hU), Or.inl hz]
      · rintro (hz | hz)
        · exact Or.inr hz
        · by_cases hzy : z = y
          · exact Or.inl hzy
          · exact Or.inr (hUV ⟨interior_subset hz, hzy⟩)
    refine ⟨insert y V, ?_, hins ▸ hG.connectedComponentIn.union isOpen_interior,
      mem_insert _ _, ?_⟩
    · exact insert_subset (mem_of_mem_nhds hO) (hVG.trans (sdiff_subset.trans interior_subset))
    · rw [insert_sdiff_of_mem _ (mem_singleton y),
        sdiff_singleton_eq_self fun h ↦ (hVG h).2 rfl]
      exact isPreconnected_connectedComponentIn
  · have h1 : U = {y} := (sdiff_eq_empty.1 (not_nonempty_iff_eq_empty.1 hne)).antisymm
      (singleton_subset_iff.2 (mem_of_mem_nhds hU))
    refine ⟨{y}, h1 ▸ hUO.trans interior_subset, isOpen_singleton_iff_nhds_eq_pure y |>.2 ?_,
      rfl, by simp [isPreconnected_empty]⟩
    exact le_antisymm (Filter.le_pure_iff.2 (h1 ▸ hU)) (pure_le_nhds y)

end EvenCovers

namespace GraphCurve

open Graph EvenCovers

/-! ### No local cut points -/

/-- The curve has no local cut points. -/
theorem noLocalCut : NoLocalCut Curve := by
  refine noLocalCut_of_nhds fun x O hO ↦ ?_
  obtain ⟨W, hWO, hW, hxW⟩ := mem_nhds_iff.1 hO
  obtain ⟨a, rfl⟩ := q_surjective x
  obtain ⟨a', ha', hpart⟩ : ∃ a', Rel a a' ∧ ∀ c, Rel a c → c = a ∨ c = a' := by
    obtain ⟨b, hb⟩ := exists_partner a
    by_cases h : Rel a b
    · exact ⟨b, h, hb⟩
    · exact ⟨a, Rel.refl a, fun c hc ↦ (hb c hc).elim Or.inl fun h1 ↦ absurd (h1 ▸ hc) h⟩
  obtain ⟨n, -, hn⟩ := exists_level hW hxW 0
  let K : Set Thread := {b | (graph n).E (b.at n) (a.at n)}
  let D (k : ℕ) : Set Thread := {b | b ∈ K ∧ b.at (k + 1) ≠ a.at (k + 1) ∧
    b.at (k + 1) ≠ a'.at (k + 1)}
  have hdet {k : ℕ} (hk : n ≤ k + 1) {b c : Thread} (h : b.at (k + 1) = c.at (k + 1))
      (hb : b ∈ D k) : c ∈ D k := by
    refine ⟨?_, h ▸ hb.2.1, h ▸ hb.2.2⟩
    change (graph n).E (c.at n) (a.at n)
    rw [← at_eq_of_le hk h]
    exact hb.1
  have hconn (k : ℕ) (hk : n ≤ k) : (graph (k + 1)).Conn (level (D k) (k + 1)) := by
    have h1 : (graph k).Conn (level K k) := conn_cylinder (conn_ball _ (a.at n)) k hk
    obtain ⟨i, hi1, hi2⟩ : ∃ i : Fin 4, i ≠ idx (G := graph k) (a.at (k + 1)) ∧
        i ≠ idx (G := graph k) (a'.at (k + 1)) := by
      generalize idx (G := graph k) (a.at (k + 1)) = s
      generalize idx (G := graph k) (a'.at (k + 1)) = t
      revert s t
      decide
    refine Conn.lift (G := graph k) h1 ?_ i ?_
    · rintro _ ⟨b, hb, rfl⟩
      exact ⟨b, hb.1, (down_at b k).symm⟩
    · rintro v w h ⟨b, hb, rfl⟩ -
      obtain ⟨c, hc⟩ := exists_thread (k + 1) (up (G := graph k) (b.at k) w i h)
      refine ⟨c, ⟨?_, fun h2 ↦ hi1 ?_, fun h2 ↦ hi2 ?_⟩, hc⟩
      · change (graph n).E (c.at n) (a.at n)
        have h2 : c.at k = b.at k := by
          rw [← down_at c k, hc]
          rfl
        rw [at_eq_of_le hk h2]
        exact hb
      · rw [← h2, hc]
        rfl
      · rw [← h2, hc]
        rfl
  have hpre (k : ℕ) (hk : n ≤ k) : IsPreconnected (q '' D k) := by
    have h1 : D k = {b | b.at (k + 1) ∈ level (D k) (k + 1)} := by
      ext b
      constructor
      · exact fun hb ↦ ⟨b, hb, rfl⟩
      · rintro ⟨c, hc, hcb⟩
        exact hdet (hk.trans (Nat.le_succ k)) hcb hc
    rw [h1]
    exact isPreconnected_image (isClopen_level (k + 1) fun v ↦ v ∈ level (D k) (k + 1)).isClosed
      (k + 1) (conn_cylinder (hconn k hk))
  have hmono {k l : ℕ} (hkl : k ≤ l) : D k ⊆ D l := fun b hb ↦
    ⟨hb.1, fun h ↦ hb.2.1 (at_eq_of_le (Nat.succ_le_succ hkl) h),
      fun h ↦ hb.2.2 (at_eq_of_le (Nat.succ_le_succ hkl) h)⟩
  refine ⟨q '' K, hn.trans hWO, Filter.mem_of_superset
    ((isOpen_star n _).mem_nhds (self_mem_star n a)) (star_subset n _), ?_⟩
  have hunion : q '' K \ {q a} = ⋃₀ range fun k ↦ q '' D (n + k) := by
    ext z
    constructor
    · rintro ⟨⟨b, hb, rfl⟩, hba⟩
      have h1 : ∃ k, b.at k ≠ a.at k := by
        by_contra! hcon
        exact hba (congrArg q (Subtype.ext (funext hcon)))
      have h2 : ∃ k, b.at k ≠ a'.at k := by
        by_contra! hcon
        refine hba ?_
        rw [show b = a' from Subtype.ext (funext hcon)]
        exact (q_eq.2 ha').symm
      obtain ⟨k, hk⟩ := h1
      obtain ⟨l, hl⟩ := h2
      exact ⟨_, ⟨k + l, rfl⟩, b, ⟨hb, fun h ↦ hk (at_eq_of_le (by omega) h),
        fun h ↦ hl (at_eq_of_le (by omega) h)⟩, rfl⟩
    · rintro ⟨_, ⟨k, rfl⟩, b, hb, rfl⟩
      refine ⟨⟨b, hb.1, rfl⟩, fun h ↦ ?_⟩
      rcases hpart b (q_eq.1 (show q b = q a from h)).symm with rfl | rfl
      · exact hb.2.1 rfl
      · exact hb.2.2 rfl
  rw [hunion]
  refine IsPreconnected.sUnion_directed ?_ ?_
  · rintro _ ⟨k, rfl⟩ _ ⟨l, rfl⟩
    exact ⟨_, ⟨k + l, rfl⟩, image_mono (hmono (by omega)), image_mono (hmono (by omega))⟩
  · rintro _ ⟨k, rfl⟩
    exact hpre _ (Nat.le_add_right n k)

/-! ### Maps with small support -/

/-- The points with a thread through a vertex. -/
def cyl (n : ℕ) (v : (graph n).V) : Set Curve := q '' {b | b.at n = v}

private theorem conn_singleton (G : Graph) (v : G.V) : G.Conn {v} := by
  rintro B hB ⟨x, hx⟩ -
  exact hB.antisymm (singleton_subset_iff.2 ((hB hx : x = v) ▸ hx))

private theorem isPreconnected_level {n : ℕ} {A : Set (graph n).V} (hA : (graph n).Conn A) :
    IsPreconnected (q '' {b | b.at n ∈ A}) :=
  isPreconnected_image (isClopen_level n fun v ↦ v ∈ A).isClosed n (conn_cylinder hA)

private theorem isClosed_level (n : ℕ) (P : (graph n).V → Prop) :
    IsClosed (q '' {b | P (b.at n)}) :=
  isClosed_image (isClopen_level n P).isClosed

private theorem exists_meet {n : ℕ} {x y : (graph n).V} (h : (graph n).E x y) :
    ∃ b c : Thread, b.at n = x ∧ c.at n = y ∧ q b = q c := by
  have h1 := isPreconnected_level ((conn_singleton _ x).union (conn_singleton _ y) rfl rfl h)
  obtain ⟨b₀, hb₀⟩ := exists_thread n x
  obtain ⟨c₀, hc₀⟩ := exists_thread n y
  obtain ⟨_, -, ⟨b, hb, rfl⟩, c, hc, hbc⟩ := isPreconnected_closed_iff.1 h1 _ _
    (isClosed_level n (· = x)) (isClosed_level n (· = y)) (by
      rintro _ ⟨b, hb | hb, rfl⟩
      exacts [Or.inl ⟨b, hb, rfl⟩, Or.inr ⟨b, hb, rfl⟩])
    ⟨_, ⟨b₀, Or.inl hb₀, rfl⟩, ⟨b₀, hb₀, rfl⟩⟩ ⟨_, ⟨c₀, Or.inr hc₀, rfl⟩, ⟨c₀, hc₀, rfl⟩⟩
  exact ⟨b, c, hb, hc, hbc.symm⟩

/-- A cylinder is nonempty. -/
theorem cyl_nonempty (n : ℕ) (v : (graph n).V) : (cyl n v).Nonempty := by
  obtain ⟨b, hb⟩ := exists_thread n v
  exact ⟨q b, b, hb, rfl⟩

/-- A cylinder is connected. -/
theorem isPreconnected_cyl (n : ℕ) (v : (graph n).V) : IsPreconnected (cyl n v) :=
  isPreconnected_level (conn_singleton _ v)

/-- A cylinder contains the support of a map without a half on the cylinder. The map vanishes near
a smaller cylinder. -/
theorem exists_step (n : ℕ) (v : (graph n).V) : ∃ v' : (graph (n + 2)).V,
    cyl (n + 2) v' ⊆ cyl n v ∧ ∃ h : C(Curve, T), (∀ x ∉ cyl n v, h x = 0) ∧
      (∃ O, IsOpen O ∧ cyl (n + 2) v' ⊆ O ∧ ∀ x ∈ O, h x = 0) ∧
      ¬ ∃ s : Curve → T, ContinuousOn s (cyl n v) ∧ ∀ x ∈ cyl n v, 2 • s x = h x := by
  classical
  let a (i : Fin 4) : (graph (n + 1)).V := up (G := graph n) v v i ((graph n).refl v)
  have ha (i j : Fin 4) : (graph (n + 1)).E (a i) (a j) := E_of_down_eq rfl
  let u (i j k : Fin 4) : (graph (n + 2)).V := up (G := graph (n + 1)) (a i) (a j) k (ha i j)
  have hu {i j k i' j' k' : Fin 4} (h : u i j k = u i' j' k') : i = i' ∧ k = k' :=
    ⟨congrArg (idx (G := graph n)) (congrArg (down (G := graph (n + 1))) h),
      congrArg (idx (G := graph (n + 1))) h⟩
  have hsub (i j k : Fin 4) {b : Thread} (hb : b.at (n + 2) = u i j k) : b.at n = v := by
    rw [← down_at b n, ← down_at b (n + 1), hb]
    rfl
  let X := u 0 1 0
  let Y := u 1 0 0
  have hXY : X ≠ Y := fun h ↦ absurd (hu h).1 (by decide)
  have hX1 : u 0 1 1 ≠ X := fun h ↦ absurd (hu h).2 (by decide)
  have hX1Y : u 0 1 1 ≠ Y := fun h ↦ absurd (hu h).1 (by decide)
  let Z : Set Curve := q '' {b | b.at (n + 2) ≠ X}
  have hZ : IsClosed Z := isClosed_level (n + 2) (· ≠ X)
  have hXc : IsClosed (cyl (n + 2) X) := isClosed_level (n + 2) (· = X)
  let F₀ : Set Curve := cyl (n + 2) X ∩ q '' {b | b.at (n + 2) ≠ X ∧ b.at (n + 2) ≠ Y}
  let F₁ : Set Curve := cyl (n + 2) X ∩ cyl (n + 2) Y
  have hF : Disjoint F₀ F₁ := by
    refine disjoint_left.2 ?_
    rintro _ ⟨⟨b, hb, rfl⟩, c, ⟨hc, hc'⟩, hbc⟩ ⟨-, d, hd, hbd⟩
    have hb : b.at (n + 2) = X := hb
    have hd : d.at (n + 2) = Y := hd
    obtain ⟨b', hb'⟩ := exists_partner b
    rcases hb' c (q_eq.1 hbc).symm with rfl | rfl
    · exact hc hb
    · rcases hb' d (q_eq.1 hbd).symm with rfl | rfl
      · exact hXY (hb.symm.trans hd)
      · exact hc' hd
  obtain ⟨ψ, hψ0, hψ1, -⟩ := exists_continuous_zero_one_of_isClosed
    (hXc.inter (isClosed_level (n + 2) fun w ↦ w ≠ X ∧ w ≠ Y))
    (hXc.inter (isClosed_level (n + 2) (· = Y))) hF
  let h (x : Curve) : T := if x ∈ cyl (n + 2) X then ((ψ x : ℝ) : T) else 0
  have hhX (x : Curve) (hx : x ∈ cyl (n + 2) X) : h x = ((ψ x : ℝ) : T) := ite_eq_left hx
  have hhZ (x : Curve) (hx : x ∈ Z) : h x = 0 := by
    by_cases hxX : x ∈ cyl (n + 2) X
    · rw [hhX x hxX]
      obtain ⟨c, hc, rfl⟩ := hx
      by_cases hcY : c.at (n + 2) = Y
      · rw [hψ1 ⟨hxX, c, hcY, rfl⟩]
        exact AddCircle.coe_period 1
      · rw [hψ0 ⟨hxX, c, ⟨hc, hcY⟩, rfl⟩]
        exact AddCircle.coe_zero 1
    · exact ite_eq_right hxX
  have hcov : cyl (n + 2) X ∪ Z = univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨b, rfl⟩ := q_surjective x
    exact (em (b.at (n + 2) = X)).imp (fun h ↦ ⟨b, h, rfl⟩) fun h ↦ ⟨b, h, rfl⟩
  have hcont : Continuous h := by
    rw [← continuousOn_univ, ← hcov]
    refine ContinuousOn.union_of_isClosed ?_ ?_ hXc hZ
    · exact (Continuous.continuousOn (by fun_prop)).congr hhX
    · exact continuousOn_const.congr hhZ
  have haa {i j : Fin 4} (h : a i = a j) : i = j := congrArg (idx (G := graph n)) h
  refine ⟨u 2 2 0, ?_, ⟨h, hcont⟩, fun x hx ↦ ite_eq_right fun hxX ↦ hx ?_,
    ⟨star (n + 2) (u 2 2 0), isOpen_star _ _, ?_, fun x hx ↦ hhZ x ?_⟩, ?_⟩
  · rintro _ ⟨b, hb, rfl⟩
    exact ⟨b, hsub _ _ _ hb, rfl⟩
  · obtain ⟨b, hb, rfl⟩ := hxX
    exact ⟨b, hsub _ _ _ hb, rfl⟩
  · rintro _ ⟨b, hb, rfl⟩
    exact (show b.at (n + 2) = u 2 2 0 from hb) ▸ self_mem_star (n + 2) b
  · obtain ⟨b, hb, rfl⟩ := star_subset _ _ hx
    refine ⟨b, fun h1 ↦ ?_, rfl⟩
    have h2 : (graph (n + 2)).E X (u 2 2 0) := (show b.at (n + 2) = X from h1) ▸ hb
    rcases h2 with h2 | ⟨h2, -, -⟩
    · exact absurd (haa h2) (by decide)
    · exact absurd (haa h2) (by decide)
  rintro ⟨s, hsc, hs⟩
  have hs (x : Curve) (hx : x ∈ cyl n v) : 2 • s x = h x := hs x hx
  -- two points of the frontier of the support
  obtain ⟨b₁, c₁, hb₁, hc₁, h1⟩ := exists_meet (n := n + 2) (x := X) (y := Y)
    (E_up (G := graph (n + 1)) 0 (ha 0 1))
  obtain ⟨b₀, c₀, hb₀, hc₀, h0⟩ := exists_meet (n := n + 2) (x := X) (y := u 0 1 1)
    (E_of_down_eq rfl)
  have key1 : s (q b₁) - ((ψ (q b₁) / 2 : ℝ) : T) = s (q b₀) - ((ψ (q b₀) / 2 : ℝ) : T) := by
    refine eq_of_torsion_map (f := fun x ↦ s x - ((ψ x / 2 : ℝ) : T))
      (isPreconnected_level (conn_singleton _ X)) ((hsc.mono ?_).sub
        (Continuous.continuousOn (by fun_prop))) ?_
      ⟨b₁, hb₁, rfl⟩ ⟨b₀, hb₀, rfl⟩
    · rintro _ ⟨b, hb, rfl⟩
      exact ⟨b, hsub _ _ _ hb, rfl⟩
    rintro _ ⟨b, hb, rfl⟩
    rw [smul_sub, hs _ ⟨b, hsub _ _ _ hb, rfl⟩, hhX _ ⟨b, hb, rfl⟩, ← AddCircle.coe_nsmul]
    simp [mul_div_cancel₀]
  have key2 : s (q c₁) = s (q c₀) := by
    have h2 : (graph (n + 2)).Conn (({Y} ∪ {u 1 0 1}) ∪ {u 0 1 1}) :=
      ((conn_singleton _ Y).union (conn_singleton _ (u 1 0 1)) rfl rfl (E_of_down_eq rfl)).union
        (conn_singleton _ (u 0 1 1)) (Or.inr rfl) rfl (E_up (G := graph (n + 1)) 1 (ha 1 0))
    refine eq_of_torsion_map (f := s) (isPreconnected_level h2) (hsc.mono ?_) ?_
      ⟨c₁, Or.inl (Or.inl hc₁), rfl⟩ ⟨c₀, Or.inr hc₀, rfl⟩
    · rintro _ ⟨b, (hb | hb) | hb, rfl⟩ <;> exact ⟨b, hsub _ _ _ hb, rfl⟩
    rintro _ ⟨b, (hb | hb) | hb, rfl⟩
    · rw [hs _ ⟨b, hsub _ _ _ hb, rfl⟩]
      exact hhZ _ ⟨b, fun h ↦ hXY (h.symm.trans hb), rfl⟩
    · rw [hs _ ⟨b, hsub _ _ _ hb, rfl⟩]
      exact hhZ _ ⟨b, fun h ↦ absurd (hu (h.symm.trans hb)).1 (by decide), rfl⟩
    · rw [hs _ ⟨b, hsub _ _ _ hb, rfl⟩]
      exact hhZ _ ⟨b, fun h ↦ hX1 (hb.symm.trans h), rfl⟩
  have hψb₁ : ψ (q b₁) = 1 := hψ1 ⟨⟨b₁, hb₁, rfl⟩, c₁, hc₁, h1.symm⟩
  have hψb₀ : ψ (q b₀) = 0 := hψ0 ⟨⟨b₀, hb₀, rfl⟩, c₀, ⟨fun h ↦ hX1 (hc₀.symm.trans h),
    fun h ↦ hX1Y (hc₀.symm.trans h)⟩, h0.symm⟩
  rw [hψb₁, hψb₀, h1, h0, key2, sub_right_inj, zero_div] at key1
  have h3 := AddCircle.norm_half_period_eq (p := (1 : ℝ))
  rw [key1] at h3
  norm_num at h3

/-- There is a sequence of maps to the circle which vanish on an open set, such that the
difference of two different members is not a double. -/
theorem exists_sequence : ∃ (o : Curve) (B : Set Curve), IsOpen B ∧ o ∈ B ∧
    ∃ h : ℕ → C(Curve, T), (∀ n, ∀ x ∈ B, h n x = 0) ∧
      ∀ i j, i < j → ¬ ∃ s : C(Curve, T), h j - h i = 2 • s := by
  choose f hf h h0 h1 h2 using exists_step
  choose O hO hfO h1 using h1
  let S : ℕ → Σ n, (graph n).V := Nat.rec ⟨0, ()⟩ fun _ p ↦ ⟨p.1 + 2, f p.1 p.2⟩
  let V (n : ℕ) : Set Curve := cyl (S n).1 (S n).2
  let H (n : ℕ) : C(Curve, T) := h (S n).1 (S n).2
  have hV : Antitone V := antitone_nat_of_succ_le fun n ↦ hf (S n).1 (S n).2
  have hH0 (n : ℕ) (x : Curve) (hx : x ∉ V n) : H n x = 0 := h0 _ _ x hx
  have hH1 (n : ℕ) (x : Curve) (hx : x ∈ V (n + 1)) : H n x = 0 := h1 _ _ x (hfO _ _ hx)
  obtain ⟨o, ho⟩ : ∃ o, o ∉ V 1 := by
    by_contra! hcon
    refine h2 (S 0).1 (S 0).2 ⟨0, continuousOn_const, fun x _ ↦ ?_⟩
    exact (smul_zero 2).trans (hH1 0 x (hcon x)).symm
  refine ⟨o, (V 1)ᶜ, (isClosed_level _ (· = (S 1).2)).isOpen_compl, ho, fun n ↦ H (n + 1),
    fun n x hx ↦ hH0 (n + 1) x fun h ↦ hx (hV (Nat.le_add_left 1 n) h), fun i j hij ⟨s, hs⟩ ↦ ?_⟩
  refine h2 (S (j + 1)).1 (S (j + 1)).2 ⟨s, s.continuous.continuousOn, fun x hx ↦ ?_⟩
  have h3 : H (j + 1) x - H (i + 1) x = 2 • s x := congrArg (fun f : C(Curve, T) ↦ f x) hs
  rw [← h3, hH1 (i + 1) x (hV (show i + 1 + 1 ≤ j + 1 by omega) hx), sub_zero]

/-- There are two maps to the circle with disjoint supports and without halves. One of them has no
half on a connected set, and the other one vanishes near this set. -/
theorem exists_pair : ∃ (φ a : C(Curve, T)) (A O : Set Curve), IsOpen O ∧ A ⊆ O ∧
    IsPreconnected A ∧ A.Nonempty ∧ (∀ x ∈ O, φ x = 0) ∧ (∀ x ∉ A, a x = 0) ∧
    (¬ ∃ s : Curve → T, ContinuousOn s A ∧ ∀ x ∈ A, 2 • s x = a x) ∧
    ¬ ∃ s : C(Curve, T), ∀ x, 2 • s x = φ x := by
  obtain ⟨v, -, φ, -, ⟨O, hO, hvO, hφ⟩, h⟩ := exists_step 0 ()
  obtain ⟨-, -, a, ha, -, h'⟩ := exists_step 2 v
  exact ⟨φ, a, _, O, hO, hvO, isPreconnected_cyl _ _, cyl_nonempty _ _, hφ, ha, h',
    fun ⟨s, hs⟩ ↦ h ⟨s, s.continuous.continuousOn, fun x _ ↦ hs x⟩⟩

end GraphCurve

end TopologyByExample.OpenProblems.Resolved
