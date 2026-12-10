/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp2703.FiniteTests

/-!
# Finite products of block hyperspaces are Baire

For finitely many blocks `Block (b k)`, the product of their Vietoris hyperspaces is a Baire space
(`baireSpace_blocks`). Given dense open sets `G n` and a nonempty open set `U`, one builds a
sequence of finite systems of words. Each system describes a basic product test: in every block,
hit each word cylinder and stay inside their union. The next system is a test inside `G n` that
refines the previous one after a prescribed letter has been appended to every word. The choices
of refinements are fixed first; a stationary-set reflection (`reflect`) then gives an ordinal `a`
in the tail of every block, above all ordinal letters of the refinements of systems whose letters
lie below `a`. Appending, at stage `n`, the `n`th term of a sequence with strict supremum `a` keeps
all letters below `a` and makes the letters cofinal in `a`, so every branch through the systems is
a point of each block (`branch_mem`), and the branches form, in every block, a closed set meeting
every test (`fuse_tests`).

The argument was proposed by an AI model (OpenAI's Codex, GPT-6.2 Astra), whose partial
formalization this file completes; it was checked by Claude agents and by Lean.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2703

open Set Function Cardinal Order WijsmanBaire PiNat

noncomputable section

/-! ### Reflection and tails -/

/-- A stationary tail contains a strict countable supremum above `initial`, bounding the values
of `choice` at every point lifted from a parameter set of size at most `𝔠` attached to a smaller
ordinal. -/
theorem reflect (i : ℕ) (initial : CTK) {Q : Type} (choice : Q → CTK) (small : CTK → Type)
    (hs : ∀ b, #(small b) ≤ 𝔠) (lift : ∀ b, small b → Q) :
    ∃ a ∈ tail i, initial < a ∧ (∃ g : ℕ → CTK, IsStar g a) ∧
      ∀ b < a, ∀ x : small b, choice (lift b x) < a := by
  have bounded (b : CTK) : ∃ c : CTK, ∀ x : small b, choice (lift b x) < c :=
    exists_gt_of_mk_lt (fun x ↦ choice (lift b x))
      ((hs b).trans_lt (by rw [cof_CTK]; exact lt_succ _))
  choose f hf using bounded
  obtain ⟨a, ha, hi, closed, star⟩ := reflection_point i f initial
  exact ⟨a, ha, hi, star, fun b hb x ↦ (hf b x).trans (closed b hb)⟩

/-! ### Basic tests in one block -/

/-- A basic test only depends on the word prefixes, and shrinks when the words are refined. -/
theorem basicSet_mono (i : ℕ) {S T : Set (Amb CTK)} {l m : ℕ} (hl : l ≤ m)
    (back : ∀ t ∈ T, ∃ s ∈ S, t ∈ cylinder s l) (fwd : ∀ s ∈ S, ∃ t ∈ T, t ∈ cylinder s l) :
    basicSet (fun _ ↦ tail i) T m ⊆ basicSet (fun _ ↦ tail i) S l := by
  intro F hF
  refine ⟨fun x hx ↦ ?_, fun s hs ↦ ?_⟩
  · obtain ⟨t, ht, hxt⟩ := hF.1 x hx
    obtain ⟨s, hs, hts⟩ := back t ht
    exact ⟨s, hs, fun k hk ↦ (hxt k (hk.trans_le hl)).trans (hts k hk)⟩
  · obtain ⟨t, ht, hts⟩ := fwd s hs
    obtain ⟨x, hx, hxt⟩ := hF.2 t ht
    exact ⟨x, hx, fun k hk ↦ (hxt k (hk.trans_le hl)).trans (hts k hk)⟩

/-- A nonempty basic test has a nonempty set of words. -/
theorem nonempty_of_basicSet {i : ℕ} {S : Set (Amb CTK)} {l : ℕ}
    (h : (basicSet (fun _ ↦ tail i) S l).Nonempty) : S.Nonempty := by
  obtain ⟨F, hF⟩ := h
  obtain ⟨x, hx⟩ := F.property.2
  obtain ⟨s, hs, -⟩ := hF.1 x hx
  exact ⟨s, hs⟩

/-- A finite nonempty set of words gives a nonempty basic test. -/
theorem basicSet_nonempty (i : ℕ) {S : Set (Amb CTK)} (hS : S.Finite) (hne : S.Nonempty)
    (l : ℕ) : (basicSet (fun _ ↦ tail i) S l).Nonempty := by
  choose p hp using fun s : Amb CTK ↦ extend_prefix i s l
  refine ⟨⟨p '' S, (hS.image p).isClosed, hne.image p⟩, ?_, fun s hs ↦ ⟨p s, ⟨s, hs, rfl⟩, hp s⟩⟩
  rintro _ ⟨s, hs, rfl⟩
  exact ⟨s, hs, hp s⟩

/-- Any nonempty Vietoris open set contains finite cylinder tests of all sufficiently large
depths. -/
theorem finite_tests_inside (i : ℕ) {U : Set (VietorisHyperspace (Block i))}
    (ho : IsOpen U) (hU : U.Nonempty) : ∃ l₀ : ℕ, ∀ l ≥ l₀, ∃ S : Set (Amb CTK),
      S.Finite ∧ S.Nonempty ∧ basicSet (fun _ ↦ tail i) S l ⊆ U := by
  classical
  obtain ⟨A, ha⟩ := hU
  obtain ⟨O, V, hO, hAO, hfin, hV, hin⟩ := exists_basic_nhd ho ha
  let T := insert O V
  have ht : T.Finite := hfin.insert O
  let := ht.fintype
  have hit (W : ↥T) : ∃ x : Block i, x ∈ W.val ∩ O := by
    obtain ⟨W, hw⟩ := W
    rcases hw with rfl | hw
    · obtain ⟨x, hx⟩ := A.property.2
      exact ⟨x, hAO hx, hAO hx⟩
    · obtain ⟨x, hx, hxw⟩ := (hV W hw).2
      exact ⟨x, hxw, hAO hx⟩
  have opened (W : ↥T) : IsOpen W.val := by
    rcases W.property with e | h
    · simpa [e] using hO
    · exact (hV _ h).1
  choose a hA using hit
  choose len hlen using fun W ↦ exists_cylinder_subset ((opened W).inter hO) (hA W)
  refine ⟨Finset.univ.sup len, fun l hl ↦ ?_⟩
  let S := range (fun j ↦ (a j).val)
  refine ⟨S, finite_range _, ⟨_, mem_range_self (⟨O, mem_insert O V⟩ : ↥T)⟩,
    fun F hf ↦ hin F ?_ ?_⟩
  · intro x hx
    obtain ⟨_, ⟨j, rfl⟩, he⟩ := hf.1 x hx
    exact (hlen j x (cylinder_anti _ ((Finset.le_sup (Finset.mem_univ j)).trans hl) he)).2
  · intro W hW
    let j : ↥T := ⟨W, mem_insert_of_mem _ hW⟩
    obtain ⟨x, hx, he⟩ := hf.2 _ (mem_range_self j)
    exact ⟨x, hx, (hlen j x (cylinder_anti _ ((Finset.le_sup (Finset.mem_univ j)).trans hl)
      he)).1⟩

/-! ### Finite words -/

/-- A finite word of letters, as pairs of a natural number and an ordinal. -/
abbrev Word := List (ℕ × CTK)

/-- The ordinal of the padding letter. -/
def padOrd : CTK := Classical.arbitrary CTK

/-- A finite word read as an infinite sequence, padded with the letter `(0, padOrd)`. -/
def dec (w : Word) : Amb CTK := fun k ↦
  match w[k]? with
  | some p => ⟨p.1, p.2⟩
  | none => ⟨0, padOrd⟩

/-- The prefix of length `l` of an infinite sequence, as a finite word. -/
def enc (l : ℕ) (s : Amb CTK) : Word := List.ofFn fun k : Fin l ↦ ((s k).yv, (s k).fv)

theorem dec_enc (l : ℕ) (s : Amb CTK) : dec (enc l s) ∈ cylinder s l := by
  intro k hk
  simp [dec, enc, hk]

/-- Each ordinal letter of a decoded word is an ordinal of the word or the padding ordinal. -/
theorem dec_fv (w : Word) (k : ℕ) :
    (dec w k).fv = padOrd ∨ ∃ y, (y, (dec w k).fv) ∈ w := by
  unfold dec
  rcases h : w[k]? with _ | p
  · exact Or.inl rfl
  · exact Or.inr ⟨p.1, List.mem_of_getElem? h⟩

/-- Truncate or pad a word to length `l` and append the letter `(0, d)`. -/
def ext (l : ℕ) (d : CTK) (w : Word) : Word := enc l (dec w) ++ [(0, d)]

theorem dec_ext_lt (l : ℕ) (d : CTK) (w : Word) : dec (ext l d w) ∈ cylinder (dec w) l := by
  intro k hk
  simp [dec, ext, enc, List.getElem?_append_left, hk]

theorem dec_ext_eq (l : ℕ) (d : CTK) (w : Word) : dec (ext l d w) l = ⟨0, d⟩ := by
  simp [dec, ext, enc]

/-! ### Product tests -/

variable {ι : Type} [Finite ι] (b : ι → ℕ)

/-- The words of one block of a system, as infinite sequences. -/
def words (σ : List Word) : Set (Amb CTK) := dec '' {w | w ∈ σ}

theorem words_finite (σ : List Word) : (words σ).Finite := (List.finite_toSet σ).image _

/-- The product test of a system of words of depth `l`. -/
def test (σ : ι → List Word) (l : ℕ) : Set (∀ k : ι, VietorisHyperspace (Block (b k))) :=
  univ.pi fun k ↦ basicSet (fun _ ↦ tail (b k)) (words (σ k)) l

theorem isOpen_test (σ : ι → List Word) (l : ℕ) : IsOpen (test b σ l) :=
  isOpen_set_pi finite_univ fun _ _ ↦ isOpen_basicSet (words_finite _) l

/-- The system obtained by appending `(0, d)` to every word truncated to length `l`. -/
def extSys (σ : ι → List Word) (l : ℕ) (d : CTK) : ι → List Word :=
  fun k ↦ (σ k).map (ext l d)

omit [Finite ι] in
theorem test_ext_subset (σ : ι → List Word) (l : ℕ) (d : CTK) :
    test b (extSys σ l d) (l + 1) ⊆ test b σ l := by
  refine pi_mono fun k _ ↦ basicSet_mono _ (Nat.le_succ l) ?_ ?_
  · rintro _ ⟨w, hw, rfl⟩
    obtain ⟨v, hv, rfl⟩ := List.mem_map.mp hw
    exact ⟨dec v, ⟨v, hv, rfl⟩, dec_ext_lt l d v⟩
  · rintro _ ⟨v, hv, rfl⟩
    exact ⟨dec (ext l d v), ⟨ext l d v, List.mem_map_of_mem hv, rfl⟩, dec_ext_lt l d v⟩

omit [Finite ι] in
theorem test_ext_nonempty {σ : ι → List Word} {l : ℕ} (h : (test b σ l).Nonempty) (d : CTK) :
    (test b (extSys σ l d) (l + 1)).Nonempty := by
  rw [test, univ_pi_nonempty_iff] at h ⊢
  intro k
  obtain ⟨_, ⟨v, hv, rfl⟩⟩ := nonempty_of_basicSet (h k)
  exact basicSet_nonempty _ (words_finite _) ⟨_, ⟨ext l d v, List.mem_map_of_mem hv, rfl⟩⟩ _

/-- Every nonempty open set of the product contains a nonempty product test of any sufficiently
large depth. -/
theorem test_inside {O : Set (∀ k : ι, VietorisHyperspace (Block (b k)))} (ho : IsOpen O)
    (hne : O.Nonempty) (k₀ : ℕ) :
    ∃ l ≥ k₀, ∃ σ : ι → List Word, test b σ l ⊆ O ∧ (test b σ l).Nonempty := by
  classical
  have := Fintype.ofFinite ι
  obtain ⟨F, hF⟩ := hne
  obtain ⟨u, hu, hsub⟩ := isOpen_pi_iff'.mp ho F hF
  choose l₀ hl₀ using fun k ↦ finite_tests_inside (b k) (hu k).1 ⟨F k, (hu k).2⟩
  let l := max k₀ (Finset.univ.sup l₀)
  have hl (k : ι) : l₀ k ≤ l := (Finset.le_sup (Finset.mem_univ k)).trans (le_max_right ..)
  choose S hS using fun k ↦ hl₀ k l (hl k)
  let σ : ι → List Word := fun k ↦ (hS k).1.toFinset.toList.map (enc l)
  have eq (k : ι) : basicSet (fun _ ↦ tail (b k)) (words (σ k)) l =
      basicSet (fun _ ↦ tail (b k)) (S k) l := by
    apply Subset.antisymm
    · apply basicSet_mono _ le_rfl
      · rintro _ ⟨w, hw, rfl⟩
        obtain ⟨s, hs, rfl⟩ := List.mem_map.mp hw
        exact ⟨s, by simpa using hs, dec_enc l s⟩
      · intro s hs
        exact ⟨_, ⟨enc l s, List.mem_map_of_mem (by simpa using hs), rfl⟩, dec_enc l s⟩
    · apply basicSet_mono _ le_rfl
      · intro s hs
        exact ⟨_, ⟨enc l s, List.mem_map_of_mem (by simpa using hs), rfl⟩,
          (mem_cylinder_iff_eq.mp (dec_enc l s)) ▸ self_mem_cylinder _ _⟩
      · rintro _ ⟨w, hw, rfl⟩
        obtain ⟨s, hs, rfl⟩ := List.mem_map.mp hw
        exact ⟨s, by simpa using hs,
          (mem_cylinder_iff_eq.mp (dec_enc l s)) ▸ self_mem_cylinder _ _⟩
  refine ⟨l, le_max_left .., σ, fun G hG ↦ hsub fun k _ ↦ (hS k).2.2 ?_, ?_⟩
  · rw [← eq k]
    exact hG k (mem_univ k)
  · rw [test, univ_pi_nonempty_iff]
    intro k
    rw [eq k]
    exact basicSet_nonempty _ (hS k).1 (hS k).2.1 l

/-! ### The fusion -/

/-- The ordinal letters of a system. -/
def entries (σ : ι → List Word) : Set CTK :=
  ⋃ k, ⋃ w ∈ {w | w ∈ σ k}, Prod.snd '' {p | p ∈ w}

theorem entries_finite (σ : ι → List Word) : (entries σ).Finite :=
  finite_iUnion fun k ↦ (List.finite_toSet (σ k)).biUnion fun w _ ↦
    (List.finite_toSet w).image _

omit [Finite ι] in
theorem mem_entries {σ : ι → List Word} {k : ι} {w : Word} (hw : w ∈ σ k) {y : ℕ} {c : CTK}
    (h : (y, c) ∈ w) : c ∈ entries σ :=
  mem_iUnion.mpr ⟨k, mem_iUnion₂.mpr ⟨w, hw, ⟨(y, c), h, rfl⟩⟩⟩

/-- The parameters of a refinement whose ordinal letters lie below `c`. -/
abbrev Small (ι : Type) (c : CTK) := ℕ × Iic c × ℕ × (ι → List (List (ℕ × Iic c)))

/-- Forget the bound on the ordinal letters of a parameter. -/
def liftSmall (c : CTK) (x : Small ι c) : ℕ × CTK × ℕ × (ι → List Word) :=
  (x.1, x.2.1.val, x.2.2.1, fun k ↦ (x.2.2.2 k).map (List.map (Prod.map id Subtype.val)))

theorem mk_small (c : CTK) : #(Small ι c) ≤ 𝔠 := by
  have := Fintype.ofFinite ι
  have nat : #ℕ ≤ 𝔠 := mk_nat ▸ aleph0_le_continuum
  have list {A : Type} (h : #A ≤ 𝔠) : #(List A) ≤ 𝔠 :=
    (mk_list_le_max _).trans (max_le aleph0_le_continuum h)
  have pairs : #(ℕ × Iic c) ≤ 𝔠 := by
    simpa only [mk_prod, lift_id] using mul_le_of_le aleph0_le_continuum nat (mk_Iic_le c)
  have fns : #(ι → List (List (ℕ × Iic c))) ≤ 𝔠 := by
    rw [mk_arrow, lift_id, lift_id, mk_fintype ι]
    exact (power_le_power_right (list (list pairs))).trans (power_nat_le aleph0_le_continuum)
  simp only [mk_prod, lift_id]
  exact mul_le_of_le aleph0_le_continuum nat (mul_le_of_le aleph0_le_continuum (mk_Iic_le c)
    (mul_le_of_le aleph0_le_continuum nat fns))

/-- Clamp an ordinal into `Iic c`. -/
def clamp (c x : CTK) : Iic c := if h : x ≤ c then ⟨x, mem_Iic.mpr h⟩ else ⟨c, mem_Iic.mpr le_rfl⟩

theorem clamp_val {c x : CTK} (h : x ≤ c) : (clamp c x).val = x := by simp [clamp, h]

omit [Finite ι] in
/-- A parameter whose ordinal letters lie below `c` is lifted from a small parameter. -/
theorem exists_liftSmall {c : CTK} (n : ℕ) {d : CTK} (hd : d ≤ c) (l : ℕ)
    {σ : ι → List Word} (hσ : ∀ e ∈ entries σ, e ≤ c) :
    ∃ x : Small ι c, liftSmall c x = (n, d, l, σ) := by
  refine ⟨(n, clamp c d, l, fun k ↦ (σ k).map (List.map (Prod.map id (clamp c)))), ?_⟩
  simp only [liftSmall, clamp_val hd, List.map_map, Prod.mk.injEq, true_and]
  funext k
  conv_rhs => rw [← List.map_id (σ k)]
  refine List.map_congr_left fun w hw ↦ ?_
  simp only [Function.comp_apply, List.map_map, id_eq]
  conv_rhs => rw [← List.map_id w]
  refine List.map_congr_left fun p hp ↦ ?_
  obtain ⟨y, e⟩ := p
  simp [clamp_val (hσ e (mem_entries hw hp))]

/-- **Fusion.** A finite product of block hyperspaces is a Baire space. -/
theorem baireSpace_blocks : BaireSpace (∀ k : ι, VietorisHyperspace (Block (b k))) := by
  classical
  have := Fintype.ofFinite ι
  refine ⟨fun G hGo hGd ↦ ?_⟩
  rw [dense_iff_inter_open]
  intro U hU hUne
  -- one refinement step, for every parameter
  have step (q : ℕ × CTK × ℕ × (ι → List Word)) : ∃ r : ℕ × (ι → List Word),
      (test b q.2.2.2 q.2.2.1).Nonempty → q.2.2.1 + 1 ≤ r.1 ∧
        test b r.2 r.1 ⊆ G q.1 ∩ test b (extSys q.2.2.2 q.2.2.1 q.2.1) (q.2.2.1 + 1) ∧
        (test b r.2 r.1).Nonempty := by
    obtain ⟨n, d, l, σ⟩ := q
    by_cases h : (test b σ l).Nonempty
    · have hne := test_ext_nonempty b h d
      have hne'' : (G n ∩ test b (extSys σ l d) (l + 1)).Nonempty := by
        rw [inter_comm]; exact (hGd n).inter_open_nonempty _ (isOpen_test b _ _) hne
      obtain ⟨l', hl', σ', hsub, hne'⟩ := test_inside b ((hGo n).inter (isOpen_test b _ _))
        hne'' (l + 1)
      exact ⟨(l', σ'), fun _ ↦ ⟨hl', hsub, hne'⟩⟩
    · exact ⟨(0, σ), fun h' ↦ absurd h' h⟩
  choose R hR using step
  -- a strict bound for the letters of each refinement
  have bnd (q : ℕ × CTK × ℕ × (ι → List Word)) : ∃ c : CTK, ∀ e ∈ entries (R q).2, e < c :=
    exists_gt_of_finite (entries_finite _)
  choose choice hchoice using bnd
  -- the starting system
  obtain ⟨l₀, -, σ₀, hσ₀U, hσ₀⟩ := test_inside b hU hUne 0
  obtain ⟨initial, hinit⟩ := exists_gt_of_finite ((entries_finite σ₀).insert padOrd)
  obtain ⟨a, ha, hia, ⟨g, hg⟩, hclose⟩ :=
    reflect (Finset.univ.sup b) initial choice (Small ι) mk_small liftSmall
  have hpad : padOrd < a := (hinit _ (mem_insert _ _)).trans hia
  -- the sequence of systems
  let st : ℕ → ℕ × (ι → List Word) := fun n ↦
    Nat.rec (l₀, σ₀) (fun n s ↦ R (n, g n, s.1, s.2)) n
  have st_succ (n : ℕ) : st (n + 1) = R (n, g n, (st n).1, (st n).2) := rfl
  have good (n : ℕ) : (test b (st n).2 (st n).1).Nonempty ∧ ∀ e ∈ entries (st n).2, e < a := by
    induction n with
    | zero => exact ⟨hσ₀, fun e he ↦ (hinit e (mem_insert_of_mem _ he)).trans hia⟩
    | succ n ih =>
      obtain ⟨hne, hlt⟩ := ih
      refine ⟨(hR _ hne).2.2, fun e he ↦ ?_⟩
      obtain ⟨c, hc, hmax⟩ := Set.exists_max_image (insert (g n) (entries (st n).2)) id
        ((entries_finite _).insert _) (insert_nonempty _ _)
      have hca : c < a := by
        rcases hc with rfl | hc
        exacts [hg.1 n, hlt c hc]
      obtain ⟨x, hx⟩ := exists_liftSmall n (hmax _ (mem_insert _ _)) (st n).1
        (fun e he ↦ hmax e (mem_insert_of_mem _ he))
      rw [st_succ] at he
      exact (hchoice _ e he).trans (hx ▸ hclose c hca x)
  have spec (n : ℕ) := hR (n, g n, (st n).1, (st n).2) (good n).1
  have hL (n : ℕ) : (st n).1 + 1 ≤ (st (n + 1)).1 := (spec n).1
  have hsub (n : ℕ) : test b (st (n + 1)).2 (st (n + 1)).1 ⊆
      G n ∩ test b (extSys (st n).2 (st n).1 (g n)) ((st n).1 + 1) := (spec n).2.1
  have grow (n : ℕ) : n ≤ (st n).1 := by
    induction n with
    | zero => exact Nat.zero_le _
    | succ n ih => exact (Nat.succ_le_succ ih).trans (hL n)
  have incL : Monotone fun n ↦ (st n).1 :=
    monotone_nat_of_le_succ fun n ↦ (Nat.le_succ _).trans (hL n)
  -- a common member of consecutive tests
  have common (n : ℕ) : ∃ F, F ∈ test b (st (n + 1)).2 (st (n + 1)).1 ∧
      F ∈ test b (extSys (st n).2 (st n).1 (g n)) ((st n).1 + 1) ∧
      F ∈ test b (st n).2 (st n).1 := by
    obtain ⟨F, hF⟩ := (good (n + 1)).1
    exact ⟨F, hF, (hsub n hF).2, test_ext_subset b _ _ _ (hsub n hF).2⟩
  -- fuse in every block
  have fuse (k : ι) : ∃ F : VietorisHyperspace (Block (b k)), ∀ n,
      F ∈ basicSet (fun _ ↦ tail (b k)) (words ((st n).2 k)) (st n).1 := by
    have hak : a ∈ tail (b k) := tail_anti (Finset.le_sup (Finset.mem_univ k)) ha
    refine fuse_tests (b k) (fun n ↦ words ((st n).2 k)) (fun n ↦ (st n).1)
      (fun n ↦ words_finite _) (nonempty_of_basicSet ⟨_, hσ₀.some_mem k (mem_univ k)⟩) incL grow
      (fun n s hs ↦ ?_) (fun n t ht ↦ ?_) (fun p hp ↦ ?_)
    · obtain ⟨F, h1, -, h3⟩ := common n
      exact (compatible_tests (b k) (Nat.le_of_succ_le (hL n)) (h3 k (mem_univ k))
        (h1 k (mem_univ k))).1 s hs
    · obtain ⟨F, h1, -, h3⟩ := common n
      exact (compatible_tests (b k) (Nat.le_of_succ_le (hL n)) (h3 k (mem_univ k))
        (h1 k (mem_univ k))).2 t ht
    · refine branch_mem (b k) hak _ _ grow (fun n s hs j _ ↦ ?_) (fun β hβ ↦ ?_) p hp
      · obtain ⟨w, hw, rfl⟩ := hs
        rcases dec_fv w j with h | ⟨y, h⟩
        · exact h ▸ hpad
        · exact (good n).2 _ (mem_entries hw h)
      · obtain ⟨m, hm⟩ := hg.2 β hβ
        refine ⟨m + 1, fun t ht ↦ ⟨(st m).1, hL m, ?_⟩⟩
        obtain ⟨F, h1, h2, -⟩ := common m
        obtain ⟨s, hs, hts⟩ := (compatible_tests (b k) (hL m) (h2 k (mem_univ k))
          (h1 k (mem_univ k))).2 t ht
        obtain ⟨w, hw, rfl⟩ := hs
        obtain ⟨v, -, rfl⟩ := List.mem_map.mp hw
        rw [hts _ (Nat.lt_succ_self _), dec_ext_eq]
        exact hm
  choose F hF using fuse
  refine ⟨F, hσ₀U fun k _ ↦ hF k 0, mem_iInter.mpr fun n ↦ ?_⟩
  exact (hsub n fun k _ ↦ hF k (n + 1)).1

end

end TopologyByExample.OpenProblems.Solutions.TbeOp2703
