# Erdős Problem #308 at every height

For every positive integer \(N\), the positive integers that are sums of distinct unit fractions with denominators in \(\{1,\ldots,N\}\) form an initial segment. Erdős and Graham asked about this property on p. 39 of their 1980 book. Croot proved it for sufficiently large \(N\). The accompanying paper proves it for every positive \(N\).

**Research direction and submission:** Elia Yousf ([eliayousf](https://github.com/eliayousf)). OpenAI Codex running GPT-6.2 Sol led proof discovery and integration. GPT-6.2 Astra agents developed and formalized auxiliary arguments and independently reviewed the mathematics.

The [write-up](proof.pdf) proves that the largest representable integer increases by at most two per height. A representation of a largest integer must contain the denominator 1, so its predecessor is representable whenever it is positive. An explicit initial range then gives the result by induction.

## Lean

`Erdos308Palomar.all_N` is the all-height variant of [Formal Conjectures #308](https://github.com/google-deepmind/formal-conjectures/blob/9097e2f90e66d2f6244209cb1c07f7120d17ec53/FormalConjectures/ErdosProblems/308.lean). The two definitions and the theorem type use the same mathematical content under a local namespace. The proof development comes from [Left to Solve PR #2208](https://github.com/GuillaumeBAUD-coder/open-math-agents/pull/2208).

`Challenge.lean` exposes the theorem statement and its two definitions. `Solution.lean` supplies the proof. `comparator.json` compares the theorem and checks the two definition bodies as dependencies of its statement.

```sh
nix develop
lake exe cache get
lake build
lake env lean Solution.lean
```

The expected warning on building the challenge is its deliberate statement placeholder.
On Linux with bubblewrap available, run `lake comparator` for the independent comparison and kernel replay.
