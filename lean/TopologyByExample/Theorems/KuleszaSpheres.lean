/-
Copyright (c) 2026 Yoshito Ishiki. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Yoshito Ishiki
-/
module

public import TopologyByExample.Spaces.SparseTwin043
import TopologyByExample.Spaces.PowerCardinalities

/-!
# Large spheres in and above Kulesza's space

Let a subspace of the countable power of the ordinal space ω₁ contain the Sipacheva
version of Kulesza's space. For every compatible metric, around every point there are
arbitrarily small positive radii whose spheres have cardinality continuum. This includes
Kulesza's original space, where finite ordinals are also allowed in the first tail class.

The key is a local fibre statement on the smaller space. Cut a continuous real function
at a rational level. If extensions regular for the two closed sides interleave, their
common limit points give continuum many points at the cut. If a prefix is regular for
neither side, either this happens further down the tree or we can keep splitting into
undecided prefixes. Continuity puts every such branch at the cut. Finally, if every
rational cut admits a regular side, obey all the regulators together. The resulting
branches agree in value. Apply this to distance from the given centre, which need not
belong to the smaller space.

Based on Y. Ishiki, *Negative answers to two questions of Martin on strongly rigid
metrics and dimension*, https://hexagonmath.org/2612.05974v1, Theorem 1.3 (A1).
The proof uses Lucas Wiman's prefix and regulator lemmas for Kulesza's space.
The gluing, interleaving and branch steps follow his proof that every nonempty prefix is
regular for a clopen set or for its complement (`Kulesza.reg_or_reg_compl`).
This file was written by OpenAI Codex (GPT-6) working under the direction of Yoshito Ishiki.
-/

open Set Filter Topology Order Cardinal Metric
open TopologyByExample.OpenProblems.Solutions.Kulesza

namespace TopologyByExample.KuleszaSpheres

private abbrev Word := List OmegaOne
private abbrev Bits := ℕ → Bool
private abbrev Tail := ℕ → OmegaOne
private abbrev Normal (s : Word) := ∀ a ∈ s, ¬ IsSuccLimit a

/-- At each stage choose two distinct permitted next coordinates. The history
determines the two choices, so the resulting branch determines every input bit. -/
private theorem branches (P : Word → OmegaOne → Prop)
    (h : ∀ s b, ∃ a, b < a ∧ P s a) :
    ∃ T : Bits → Tail, Function.Injective T ∧ ∀ u j, P (pre (T u) j) (T u j) := by
  have split (s : Word) : ∃ g : Bool → OmegaOne, Function.Injective g ∧ ∀ i, P s (g i) := by
    obtain ⟨a, -, ha⟩ := h s ⊥
    obtain ⟨b, hab, hb⟩ := h s a
    refine ⟨fun i ↦ if i then b else a, ?_, ?_⟩
    · intro i j hij
      cases i <;> cases j
      · rfl
      · exact (hab.ne hij).elim
      · exact (hab.ne' hij).elim
      · rfl
    · rintro (_ | _)
      · exact ha
      · exact hb
  choose g hg hp using split
  choose T hT using fun u : Bits ↦ exists_seq_eq_next (fun s ↦ g s (u s.length))
  have step (u : Bits) (j : ℕ) : T u j = g (pre (T u) j) (u j) := by
    simpa only [length_pre] using hT u j
  refine ⟨T, ?_, fun u j ↦ ?_⟩
  · intro u v e
    funext j
    have eq := step u j
    rw [e, step v j] at eq
    exact hg _ eq.symm
  · exact (step u j).symm ▸ hp (pre (T u) j) (u j)

/-- Simultaneously obey countably many bounds, staying in a prescribed cofinal set. -/
private theorem tails {ι : Type} [Countable ι] (F : ι → Word → OmegaOne)
    (D : OmegaOne → Prop) (hD : ∀ b, ∃ a, D a ∧ b < a) :
    ∃ T : Bits → Tail, Function.Injective T ∧
      ∀ u j, D (T u j) ∧ ∀ i, F i (pre (T u) j) < T u j := by
  apply branches (fun s a ↦ D a ∧ ∀ i, F i s < a)
  intro s b
  obtain ⟨c, hc⟩ := OmegaOne.bddAbove_of_countable (countable_range fun i ↦ F i s)
  obtain ⟨a, ha, hca⟩ := hD (max b c)
  exact ⟨a, (le_max_left _ _).trans_lt hca, ha, fun i ↦
    (hc (mem_range_self i)).trans_lt ((le_max_right _ _).trans_lt hca)⟩

private theorem injective_prefix {T : Bits → Tail} (hT : Function.Injective T)
    (s : Word) (g : Bits → KuleszaSpace) (hg : ∀ u, (g u).val = pt s (T u)) :
    Function.Injective g := by
  intro u v e
  apply hT
  funext j
  have eq := congrArg (fun z : KuleszaSpace ↦ z.val (s.length + j)) e
  change (g u).val _ = (g v).val _ at eq
  rwa [hg, hg, pt_add, pt_add] at eq

/-- The prefix is entirely inside the desired region. -/
private def Inside (U : Set KuleszaSpace) (s : Word) : Prop :=
  ∀ (z : KuleszaSpace) (t : Tail), z.val = pt s t → z ∈ U

private theorem inside_append {U : Set KuleszaSpace} {s : Word} (h : Inside U s)
    (t : Word) : Inside U (s ++ t) :=
  fun z u e ↦ h z (pt t u) (e.trans (pt_append s t u))

private def Large (U : Set KuleszaSpace) : Prop :=
  ∃ g : Bits → KuleszaSpace, Function.Injective g ∧ ∀ u, g u ∈ U

private def Moves (A : Set KuleszaSpace) (s : Word) : Set OmegaOne :=
  {a | ¬ IsSuccLimit a ∧ Reg A (s ++ [a])}

/-- A bound on the exceptional moves lets us glue the remaining regulators. -/
private theorem glue {A : Set KuleszaSpace} {s : Word} (b : OmegaOne)
    (h : ∀ a, b < a → ¬ IsSuccLimit a → Reg A (s ++ [a])) : Reg A s := by
  have pick (a : OmegaOne) : ∃ F, b < a → ¬ IsSuccLimit a → RegBy A (s ++ [a]) F := by
    by_cases ha : b < a ∧ ¬ IsSuccLimit a
    · obtain ⟨F, hF⟩ := h a ha.1 ha.2
      exact ⟨F, fun _ _ ↦ hF⟩
    · exact ⟨fun _ ↦ ⊥, fun e he ↦ (ha ⟨e, he⟩).elim⟩
  choose F hF using pick
  refine ⟨fun l ↦ l.casesOn b fun a t ↦ F a t, fun c hc z hz ↦ ?_⟩
  rw [← pt_head_tail c] at hc hz
  obtain ⟨⟨hi, hb⟩, ht⟩ := obeys_cons_iff.mp hc
  exact hF (c 0) hb hi _ ht z (hz.trans (pt_append _ _ _).symm)

/-- Interleaved regular moves force a large intersection of two closed sets.
One closure ordinal works for both sides and for all the tails. -/
private theorem interleave {U A B : Set KuleszaSpace} {s : Word}
    (hx : s ≠ []) (hs : Normal s) (hu : Inside U s)
    (hA : IsClosed A) (hB : IsClosed B)
    (ha : ¬ BddAbove (Moves A s)) (hb : ¬ BddAbove (Moves B s)) :
    Large (U ∩ (A ∩ B)) := by
  let C (i : Bool) := if i then B else A
  have pick (i : Bool) (a : OmegaOne) :
      ∃ F, a ∈ Moves (C i) s → RegBy (C i) (s ++ [a]) F := by
    by_cases h : a ∈ Moves (C i) s
    · obtain ⟨F, hF⟩ := h.2
      exact ⟨F, fun _ ↦ hF⟩
    · exact ⟨fun _ ↦ ⊥, fun e ↦ (h e).elim⟩
  choose F hF using pick
  obtain ⟨μ, hμ, hbound, hmix⟩ := exists_isSuccLimit_closed_interleave
    (fun a ↦ max (F false a []) (F true a [])) ha hb
  let d := succ^[s.length] μ
  have hn : 1 ≤ s.length := List.length_pos_iff.mpr hx
  have hd : ¬ IsSuccLimit d := not_isSuccLimit_of_limPlus hn ⟨μ, hμ, rfl⟩
  have hfd (i : Bool) (a : OmegaOne) (e : a < μ) : F i a [] < d := by
    have he := (hbound a e).trans_le (le_succ_iterate s.length μ)
    cases i
    · exact (le_max_left _ _).trans_lt he
    · exact (le_max_right _ _).trans_lt he
  have : Countable (Iio μ) := (OmegaOne.countable_Iio μ).to_subtype
  let G (v : Bool × Iio μ) (l : Word) := F v.1 v.2.val (d :: l)
  obtain ⟨T, hT, ht⟩ := tails G (LimPlus s.length) (exists_limPlus_gt s.length)
  let z (u : Bits) : KuleszaSpace :=
    ⟨_, limitPt_mem_kSet hx hs hμ (t := T u) fun j ↦ (ht u j).1⟩
  have hit (u : Bits) (i : Bool) : z u ∈ C i := by
    have hclosed : IsClosed (C i) := by cases i <;> [exact hA; exact hB]
    refine hclosed.closure_subset
      ((mem_closure_iff_nhds_basis (nhds_hasBasis_nbhd (z u))).2 fun m _ ↦ ?_)
    have near : ∃ a ∈ Moves (C i) s, ladder μ m < a ∧ a < μ := by
      have both := hmix _ (ladder_lt hμ m)
      cases i
      · exact both.1
      · exact both.2
    obtain ⟨a, hmove, hl, hlt⟩ := near
    obtain ⟨t, hobs, hw, hnb⟩ := exists_near hx hs hμ (t := T u)
      (fun j ↦ (ht u j).1) m hmove.1 hl hlt.le
      (g := fun l ↦ F i a (d :: l)) (fun j ↦ (ht u j).2 (i, ⟨a, hlt⟩))
    have ho : Obeys (F i a) (pt [d] t) := obeys_cons_iff.mpr ⟨⟨hd, hfd i a hlt⟩, hobs⟩
    refine ⟨⟨_, hw⟩, hF i a hmove _ ho _ ?_, hnb⟩
    change pt (s ++ [a, d]) t = pt (s ++ [a]) (pt [d] t)
    rw [pt_append, pt_append]
    rfl
  refine ⟨z, injective_prefix hT (s ++ [μ, d]) z (fun _ ↦ rfl), fun u ↦ ?_⟩
  exact ⟨inside_append hu [μ, d] (z u) (T u) rfl, hit u false, hit u true⟩

/-- Failure of both regularities propagates to arbitrarily large next moves
unless the closed sides already have a large intersection. -/
private theorem undecided {U A B : Set KuleszaSpace} {s : Word}
    (hx : s ≠ []) (hs : Normal s) (hu : Inside U s)
    (hA : IsClosed A) (hB : IsClosed B) (small : ¬ Large (U ∩ (A ∩ B)))
    (bad : ¬ (Reg A s ∨ Reg B s)) (b : OmegaOne) :
    ∃ a, b < a ∧ ¬ IsSuccLimit a ∧ ¬ (Reg A (s ++ [a]) ∨ Reg B (s ++ [a])) := by
  by_contra! h
  apply small
  apply interleave hx hs hu hA hB
  · rintro ⟨c, hc⟩
    apply bad
    refine .inr (glue (max b c) fun a ha hi ↦ ?_)
    exact (h a ((le_max_left _ _).trans_lt ha) hi).resolve_left fun e ↦
      ((le_max_right _ _).trans_lt ha).not_ge (hc ⟨hi, e⟩)
  · rintro ⟨c, hc⟩
    apply bad
    refine .inl (glue (max b c) fun a ha hi ↦ ?_)
    exact (h a ((le_max_left _ _).trans_lt ha) hi).resolve_right fun e ↦
      ((le_max_right _ _).trans_lt ha).not_ge (hc ⟨hi, e⟩)

/-- Every closed cover has a regular side at the given prefix or a large overlap. -/
private theorem closed_cover {U A B : Set KuleszaSpace} {s : Word}
    (hx : s ≠ []) (hs : Normal s) (hu : Inside U s)
    (hA : IsClosed A) (hB : IsClosed B) (cover : ∀ z, z ∈ A ∨ z ∈ B)
    (small : ¬ Large (U ∩ (A ∩ B))) : Reg A s ∨ Reg B s := by
  by_contra h
  let bad (x : Word) := Normal x ∧ ¬ (Reg A x ∨ Reg B x)
  have extend (t : Word) (b : OmegaOne) :
      ∃ a, b < a ∧ (bad (s ++ t) → bad (s ++ (t ++ [a]))) := by
    by_cases he : bad (s ++ t)
    · have hne : s ++ t ≠ [] := fun e ↦ hx (List.append_eq_nil_iff.mp e).1
      obtain ⟨a, ha, hi, hr⟩ := undecided hne he.1 (inside_append hu t) hA hB small he.2 b
      refine ⟨a, ha, fun _ ↦ ?_⟩
      rw [← List.append_assoc]
      refine ⟨fun y hy ↦ ?_, hr⟩
      rcases List.mem_append.mp hy with hy | hy
      · exact he.1 y hy
      · exact (List.mem_singleton.mp hy).symm ▸ hi
    · exact ⟨succ b, lt_succ b, fun e ↦ (he e).elim⟩
  obtain ⟨T, hT, ht⟩ := branches (fun t a ↦ bad (s ++ t) → bad (s ++ (t ++ [a]))) extend
  have path (u : Bits) (j : ℕ) : bad (s ++ pre (T u) j) := by
    induction j with
    | zero => rw [pre_zero, List.append_nil]; exact ⟨hs, h⟩
    | succ j ih => rw [pre_succ]; exact ht u j ih
  have hi (u : Bits) (j : ℕ) : ¬ IsSuccLimit (T u j) := by
    apply (path u (j + 1)).1
    rw [pre_succ]
    exact List.mem_append_right _ (List.mem_append_right _ (List.mem_singleton_self _))
  let z (u : Bits) : KuleszaSpace := ⟨_, pt_mem_kSet hs (hi u)⟩
  have avoid (u : Bits) (j : ℕ) :
      ¬ (Reg A (pre (z u).val (s.length + j)) ∨ Reg B (pre (z u).val (s.length + j))) := by
    change ¬ (Reg A (pre (pt s (T u)) _) ∨ Reg B (pre (pt s (T u)) _))
    rw [pre_pt]
    exact (path u j).2
  have forces (u : Bits) {D E : Set KuleszaSpace} (hc : IsClosed D)
      (hc' : Dᶜ ⊆ E) (hd : z u ∉ D) : ∃ j, Reg E (pre (z u).val (s.length + j)) := by
    obtain ⟨n, hn⟩ := reg_of_isOpen hc.isOpen_compl
      (b := z u) (pt_forall _ hs (hi u)) hd
    obtain ⟨F, hF⟩ := hn (s.length + n) (Nat.le_add_left _ _)
    exact ⟨n, F, fun c ho w hw ↦ hc' (hF c ho w hw)⟩
  apply small
  refine ⟨z, injective_prefix hT s z (fun _ ↦ rfl), fun u ↦ ⟨hu _ (T u) rfl, ?_, ?_⟩⟩
  · by_contra ha
    obtain ⟨j, hj⟩ := forces u hA (E := B) (fun {w} e ↦ (cover w).resolve_left e) ha
    exact avoid u j (.inr hj)
  · by_contra hb
    obtain ⟨j, hj⟩ := forces u hB (E := A) (fun {w} e ↦ (cover w).resolve_right e) hb
    exact avoid u j (.inl hj)

/-- A continuous real function is constant on continuum many points in each
nonempty cylinder determined by a nonempty word of isolated ordinals. -/
private theorem constant_fibre {U : Set KuleszaSpace} {s : Word} (hx : s ≠ [])
    (hs : Normal s) (hu : Inside U s) {f : KuleszaSpace → ℝ} (hf : Continuous f) :
    ∃ r, Large (U ∩ {z | f z = r}) := by
  by_contra! small
  have cut (q : ℚ) : Reg {z | f z ≤ (q : ℝ)} s ∨ Reg {z | (q : ℝ) ≤ f z} s := by
    apply closed_cover hx hs hu (isClosed_le hf continuous_const)
      (isClosed_le continuous_const hf) (fun z ↦ le_total (f z) (q : ℝ))
    rintro ⟨g, hg, h⟩
    exact small q ⟨g, hg, fun u ↦ ⟨(h u).1, le_antisymm (h u).2.1 (h u).2.2⟩⟩
  have pick (q : ℚ) :
      ∃ F, RegBy {z | f z ≤ (q : ℝ)} s F ∨ RegBy {z | (q : ℝ) ≤ f z} s F := by
    rcases cut q with ⟨F, hF⟩ | ⟨F, hF⟩
    · exact ⟨F, .inl hF⟩
    · exact ⟨F, .inr hF⟩
  choose F hF using pick
  obtain ⟨T, hT, ht⟩ := tails F (fun a ↦ ¬ IsSuccLimit a)
    (fun b ↦ ⟨succ b, not_isSuccLimit_succ _, lt_succ _⟩)
  let g (u : Bits) : KuleszaSpace := ⟨_, pt_mem_kSet hs (c := T u) fun j ↦ (ht u j).1⟩
  have obey (u : Bits) (q : ℚ) : Obeys (F q) (T u) := fun j ↦ ⟨(ht u j).1, (ht u j).2 q⟩
  have le (u v : Bits) : f (g u) ≤ f (g v) := by
    by_contra! hlt
    obtain ⟨q, hv, hu'⟩ := exists_rat_btwn hlt
    rcases hF q with h | h
    · exact hu'.not_ge (h _ (obey u q) (g u) rfl)
    · exact hv.not_ge (h _ (obey v q) (g v) rfl)
  apply small (f (g (fun _ ↦ false)))
  exact ⟨g, injective_prefix hT s g (fun _ ↦ rfl), fun u ↦
    ⟨hu _ (T u) rfl, le_antisymm (le u _) (le _ u)⟩⟩

/-- Every product neighbourhood contains a cylinder with only isolated coordinates
specified. In particular the centre need not itself be a point of Kulesza's space. -/
private theorem cylinder {x : Tail} {V : Set Tail} (hv : V ∈ 𝓝 x) :
    ∃ s : Word, s ≠ [] ∧ Normal s ∧ ∀ t : Tail, pt s t ∈ V := by
  rw [nhds_pi, Filter.mem_pi] at hv
  obtain ⟨I, hI, W, hw, hsub⟩ := hv
  obtain ⟨m, hm⟩ := hI.bddAbove
  have pick (i : ℕ) : ∃ a ∈ W i, ¬ IsSuccLimit a := by
    by_cases h : IsSuccLimit (x i)
    · obtain ⟨b, hb, hi⟩ := exists_Ioc_subset_of_mem_nhds (hw i) (not_isMin_iff.mp h.not_isMin)
      exact ⟨succ b, hi ⟨lt_succ b, succ_le_of_lt hb⟩, not_isSuccLimit_succ _⟩
    · exact ⟨x i, mem_of_mem_nhds (hw i), h⟩
  choose a ha hi using pick
  refine ⟨pre a (m + 1), List.length_pos_iff.mp ?_, ?_, ?_⟩
  · rw [length_pre]
    exact Nat.succ_pos _
  · intro y hy
    obtain ⟨i, h, rfl⟩ := List.getElem_of_mem hy
    rw [getElem_pre]
    exact hi i
  · intro t
    apply hsub
    intro i h
    have ilt : i < (pre a (m + 1)).length := by
      rw [length_pre]
      exact Nat.lt_succ_of_le (hm h)
    rw [pt_lt ilt, getElem_pre]
    exact ha i

/-- Every metric space embedded in the countable power of ω₁ with image containing
the Sipacheva version of Kulesza's space has continuum-sized spheres at arbitrarily
small positive radii about **each** centre. -/
public theorem spheres_of_embedding {X : Type} [MetricSpace X] {e : X → ℕ → OmegaOne}
    (he : IsEmbedding e) (hk : kSet ⊆ range e) (a : X) {ε : ℝ} (hε : 0 < ε) :
    ∃ r ∈ Ioo (0 : ℝ) ε, #(sphere a r) = 𝔠 := by
  choose j hj using fun z : KuleszaSpace ↦ show ∃ x, e x = z.val from hk z.property
  have inj : Function.Injective j := by
    intro z w h
    exact Subtype.ext ((hj z).symm.trans ((congrArg e h).trans (hj w)))
  have cont : Continuous j := by
    apply he.isInducing.continuous_iff.mpr
    rw [show e ∘ j = fun z : KuleszaSpace ↦ z.val from funext hj]
    exact continuous_subtypeVal
  have hball := ball_mem_nhds a hε
  rw [he.isInducing.nhds_eq_comap, mem_comap] at hball
  obtain ⟨V, hv, hV⟩ := hball
  obtain ⟨s, hx, hs, hst⟩ := cylinder hv
  have hu : Inside (j ⁻¹' ball a ε) s := by
    intro z t h
    apply hV
    change e (j z) ∈ V
    rw [hj, h]
    exact hst t
  obtain ⟨r, g, hg, hr⟩ := constant_fibre hx hs hu (cont.dist (continuous_const (y := a)))
  have eq (u : Bits) : dist (j (g u)) a = r := (hr u).2
  have pos : 0 < r := by
    by_contra! h
    have all_eq (u : Bits) : j (g u) = a :=
      dist_eq_zero.mp (le_antisymm ((eq u).trans_le h) dist_nonneg)
    have heq : (fun _ : ℕ ↦ false) = (fun _ ↦ true) :=
      hg (inj ((all_eq _).trans (all_eq _).symm))
    exact Bool.false_ne_true (congrFun heq 0)
  have lt : r < ε := (eq (fun _ ↦ false)).symm.trans_lt (mem_ball.mp (hr _).1)
  refine ⟨r, ⟨pos, lt⟩, le_antisymm ?_ ?_⟩
  · have upper : #(ℕ → OmegaOne) = 𝔠 := PowerCardinalities.omegaOne
    exact ((mk_set_le (sphere a r)).trans (mk_le_of_injective he.injective)).trans_eq upper
  · have lower : #(ℕ → Bool) = 𝔠 := PowerCardinalities.cantor
    rw [← lower]
    let F (u : Bits) : ↥(sphere a r) := ⟨j (g u), mem_sphere.mpr (eq u)⟩
    exact mk_le_of_injective (f := F) fun _ _ h ↦ hg (inj (congrArg Subtype.val h))

/-- Kulesza's original space. At a limit coordinate of index one, each later
tail entry may also be a finite ordinal. -/
@[expose] public def original : Set (ℕ → OmegaOne) :=
  {x | ¬ IsSuccLimit (x 0) ∧ ∀ k, IsSuccLimit (x k) →
    (∀ i, IsSuccLimit (x i) → i = k) ∧ x (k + 1) = succ^[k] (x k) ∧
      ∀ i, LimPlus k (x (k + 2 + i)) ∨ (k = 1 ∧ (Iio (x (k + 2 + i))).Finite)}

/-- The variant used in the catalogue is a subspace of the original. -/
public theorem subset_original : kSet ⊆ original := by
  intro x hx
  refine ⟨hx.1, fun k hk ↦ ?_⟩
  obtain ⟨hu, hd, ht⟩ := hx.2 k hk
  exact ⟨hu, hd, fun i ↦ .inl (ht i)⟩

/-- In particular, distance to any fixed centre fails to be injective. -/
public theorem not_injective_dist {X : Type} [MetricSpace X] {e : X → ℕ → OmegaOne}
    (he : IsEmbedding e) (hk : kSet ⊆ range e) (a : X) : ¬ Function.Injective (dist a) := by
  intro hi
  obtain ⟨r, -, hr⟩ := spheres_of_embedding he hk a zero_lt_one
  have hsub : (sphere a r).Subsingleton := by
    intro y hy z hz
    apply hi
    rw [dist_comm a y, dist_comm a z, mem_sphere.mp hy, mem_sphere.mp hz]
  exact (one_lt_aleph0.trans aleph0_lt_continuum).not_ge
    (hr.ge.trans hsub.cardinalMk_le_one)

/-- Use an explicit metric so that its topology is compared with the given one. -/
private theorem spheres_of_induced {X : Type} (d : MetricSpace X) (e : X → Tail)
    (hd : d.toUniformSpace.toTopologicalSpace = TopologicalSpace.induced e inferInstance)
    (hi : Function.Injective e) (hk : kSet ⊆ range e) (a : X) {ε : ℝ} (hε : 0 < ε) :
    ∃ r ∈ Ioo (0 : ℝ) ε, #(@Metric.sphere X d.toPseudoMetricSpace a r) = 𝔠 := by
  exact @spheres_of_embedding X d e ⟨⟨hd⟩, hi⟩ hk a ε hε

/-- The sphere conclusion for every compatible metric on the catalogue space. -/
public theorem spheres_sipacheva (d : MetricSpace KuleszaSpace)
    (hd : d.toUniformSpace.toTopologicalSpace =
      TopologicalSpace.induced (fun z : KuleszaSpace ↦ z.val) inferInstance)
    (a : KuleszaSpace) {ε : ℝ} (hε : 0 < ε) :
    ∃ r ∈ Ioo (0 : ℝ) ε, #(@Metric.sphere _ d.toPseudoMetricSpace a r) = 𝔠 :=
  spheres_of_induced d (fun z : KuleszaSpace ↦ z.val)
    hd Subtype.val_injective (fun {x} hx ↦ ⟨⟨x, hx⟩, rfl⟩) a hε

/-- The sphere conclusion for every compatible metric on Kulesza's original space. -/
public theorem spheres_original (d : MetricSpace ↥original)
    (hd : d.toUniformSpace.toTopologicalSpace =
      TopologicalSpace.induced (Subtype.val : ↥original → ℕ → OmegaOne) inferInstance)
    (a : ↥original) {ε : ℝ} (hε : 0 < ε) :
    ∃ r ∈ Ioo (0 : ℝ) ε, #(@Metric.sphere _ d.toPseudoMetricSpace a r) = 𝔠 :=
  spheres_of_induced d ((Subtype.val : ↥original → ℕ → OmegaOne))
    hd Subtype.val_injective (fun {x} hx ↦ ⟨⟨x, subset_original hx⟩, rfl⟩) a hε

end TopologyByExample.KuleszaSpheres
